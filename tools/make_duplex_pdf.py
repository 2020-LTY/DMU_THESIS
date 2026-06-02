#!/usr/bin/env python3
"""Create a duplex-print PDF by inserting blank pages after selected pages."""

from __future__ import annotations

import argparse
from pathlib import Path
from typing import Iterable

from pypdf import PdfReader, PdfWriter


DEFAULT_BLANK_AFTER = (1, 2, 3)
DEFAULT_SINGLE_SIDED_BOOKMARKS = ("摘要", "Abstract", "目录")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Insert blank pages after one-based physical page numbers so "
            "single-sided front pages stay on separate sheets during duplex printing."
        )
    )
    parser.add_argument("--input", required=True, type=Path, help="Source PDF path")
    parser.add_argument("--output", required=True, type=Path, help="Output PDF path")
    parser.add_argument(
        "--blank-after",
        nargs="*",
        type=int,
        default=list(DEFAULT_BLANK_AFTER),
        help="Additional one-based page numbers after which to insert blank pages",
    )
    parser.add_argument(
        "--single-sided-bookmarks",
        nargs="*",
        default=list(DEFAULT_SINGLE_SIDED_BOOKMARKS),
        help=(
            "Top-level bookmark titles whose full page ranges should be printed "
            "single-sided"
        ),
    )
    return parser.parse_args()


def add_blank_page(writer: PdfWriter, source_page) -> None:
    width = float(source_page.mediabox.width)
    height = float(source_page.mediabox.height)
    writer.add_blank_page(width=width, height=height)


def top_level_bookmark_pages(reader: PdfReader) -> list[tuple[str, int]]:
    bookmarks: list[tuple[str, int]] = []
    for item in reader.outline:
        if isinstance(item, list):
            continue
        bookmarks.append((item.title, reader.get_destination_page_number(item) + 1))
    return bookmarks


def single_sided_pages_from_bookmarks(
    reader: PdfReader, bookmark_titles: Iterable[str]
) -> set[int]:
    target_titles = set(bookmark_titles)
    if not target_titles:
        return set()

    bookmarks = top_level_bookmark_pages(reader)
    pages: set[int] = set()

    for index, (title, start_page) in enumerate(bookmarks):
        if title not in target_titles:
            continue

        if index + 1 < len(bookmarks):
            end_page = bookmarks[index + 1][1] - 1
        else:
            end_page = len(reader.pages)

        pages.update(range(start_page, end_page + 1))

    return pages


def create_duplex_pdf(
    input_pdf: Path,
    output_pdf: Path,
    blank_after: Iterable[int],
    single_sided_bookmarks: Iterable[str],
) -> None:
    reader = PdfReader(str(input_pdf))
    writer = PdfWriter()
    manual_blank_after_pages = {page for page in blank_after if page > 0}
    bookmark_blank_after_pages = single_sided_pages_from_bookmarks(
        reader, single_sided_bookmarks
    )
    blank_after_pages = manual_blank_after_pages | bookmark_blank_after_pages

    for page_number, page in enumerate(reader.pages, start=1):
        writer.add_page(page)
        if page_number in blank_after_pages:
            add_blank_page(writer, page)

    if reader.metadata:
        writer.add_metadata(dict(reader.metadata))

    output_pdf.parent.mkdir(parents=True, exist_ok=True)
    with output_pdf.open("wb") as output_file:
        writer.write(output_file)

    inserted = len(blank_after_pages.intersection(range(1, len(reader.pages) + 1)))
    print(
        f"[duplex] Created {output_pdf} from {input_pdf}: "
        f"{len(reader.pages)} pages + {inserted} blank pages"
    )
    if bookmark_blank_after_pages:
        ordered_pages = ", ".join(
            str(page) for page in sorted(bookmark_blank_after_pages)
        )
        print(f"[duplex] Single-sided bookmark pages: {ordered_pages}")


def main() -> int:
    args = parse_args()
    if not args.input.exists():
        raise FileNotFoundError(f"Input PDF not found: {args.input}")

    create_duplex_pdf(
        args.input, args.output, args.blank_after, args.single_sided_bookmarks
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
