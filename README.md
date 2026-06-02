# 大连海事大学航海学院本科毕业论文 XeLaTeX 模板

这是一个可直接编译、可直接改写的本科毕业论文 LaTeX 模板。当前 `main.tex` 本身就是模板使用说明：编译后得到的 PDF 会展示封面、摘要、正文示例、参考文献、附录、致谢以及多种使用方式。

## 快速开始

1. 修改 `main.tex` 中的 `\dmusetup{...}{...}` 字段，替换题目、姓名、学号、导师和日期。
2. 修改 `frontmatter/abstract_zh.tex` 与 `frontmatter/abstract_en.tex`，替换中英文摘要和关键词。
3. 在 `chapters/` 中新建自己的章节文件，并在 `main.tex` 中调整 `\include{chapters/...}`。
4. 在 `refs/template_references.bib` 中维护参考文献，正文中用 `\cite{key}` 引用。
5. 按需编辑 `appendix/`、`frontmatter/acknowledgement.tex` 和 `frontmatter/research_achievements.tex`。

## 编译方法

推荐使用 `XeLaTeX + Biber`。

Windows 下可直接运行：

```bat
build.bat
```

手动编译：

```bash
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

如果安装了 `latexmk`：

```bash
latexmk -xelatex main.tex
```

## 目录说明

- `dmu_thesis.cls`：论文版式、字体、标题、页眉页脚、目录、图表公式编号等统一设置。
- `main.tex`：主入口文件，负责组织前置部分、正文、参考文献、附录和其他部分。
- `frontmatter/`：封面、声明、摘要、目录、致谢、科研成果等页面。
- `chapters/`：正文章节。当前 `template_*.tex` 文件是模板说明和排版示例。
- `appendix/`：附录内容。当前 `template_*.tex` 文件是检查清单和常用代码片段。
- `refs/`：参考文献数据库。当前示例库为 `refs/template_references.bib`。
- `Figures/`：图片资源目录。
- `docs/requirements.md`：从学校 Word 参考模板提取整理的格式要求。
- `tools/make_duplex_pdf.py`：生成双面打印 PDF 的辅助脚本。

## 使用方式

- 直接改写当前项目：推荐方式，最少改路径和构建配置。
- 保留本项目作为说明书：新增自己的章节文件，只在 `main.tex` 中切换 `\include`。
- 只复用类文件：把 `dmu_thesis.cls` 和必要的 `frontmatter/` 文件复制到已有论文项目。
- 作为最小骨架：保留 `main.tex`、`dmu_thesis.cls`、`frontmatter/`、`chapters/`、`appendix/`、`refs/`、`assets/`、`tools/`，删除未使用素材。
- VS Code 写作：安装 LaTeX Workshop，使用 XeLaTeX 或 latexmk，并确保参考文献用 Biber。
- Overleaf 写作：上传项目，编译器选择 XeLaTeX，参考文献后端使用 Biber。
- 多人协作：提交 `.tex`、`.bib`、图片和脚本，忽略 `*.aux`、`*.log`、`main.pdf` 等构建产物。
- 格式核对：编译当前说明文档，对照检查封面、页码、目录、图表题注、参考文献和附录编号。

## 注意事项

- 当前模板已经过实际编译流程设计，但最终格式应以学院最新通知和官方模板为准。
- 中文字体优先使用 Windows 常见字体，不存在时回退到 TeX Live 自带字体。
- `frontmatter/research_achievements.tex` 为可选页，无科研成果时保持 `main.tex` 中对应 `\include` 注释即可。
