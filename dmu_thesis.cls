\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{dmu_thesis}[2026/03/25 DMU bachelor thesis class]

\LoadClass[a4paper,12pt,UTF8,zihao=-4,oneside,openany,scheme=plain,fontset=none]{ctexbook}

\RequirePackage{fontspec}
\RequirePackage{xeCJK}
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{indentfirst}
\RequirePackage{setspace}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{longtable}
\RequirePackage{tabularx}
\RequirePackage{enumitem}
\RequirePackage{amsmath}
\RequirePackage{newtxmath}
\RequirePackage{mathspec}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{placeins}
\RequirePackage{chngcntr}
\RequirePackage{etoolbox}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{hyperref}
\RequirePackage{bookmark}

\IfFontExistsTF{Times New Roman}{
  \setmainfont{Times New Roman}
}{
  \setmainfont{TeX Gyre Termes}
}

\IfFontExistsTF{Times New Roman}{
  \setmathsfont(Digits,Latin,Greek){Times New Roman}
  \setmathrm{Times New Roman}
  \setmathsf{Times New Roman}
  \setmathtt{Times New Roman}
}{
  \setmathsfont(Digits,Latin,Greek){TeX Gyre Termes}
  \setmathrm{TeX Gyre Termes}
  \setmathsf{TeX Gyre Termes}
  \setmathtt{TeX Gyre Termes}
}

\IfFontExistsTF{SimSun}{
  \setCJKmainfont[BoldFont=SimHei]{SimSun}
  \setCJKmonofont{SimSun}
  \setCJKfamilyfont{song}[BoldFont=SimHei]{SimSun}
  \setCJKfamilyfont{zhhei}{SimHei}
  \setCJKfamilyfont{zhfs}{FangSong}
}{
  \setCJKmainfont[BoldFont=FandolHei-Regular]{FandolSong-Regular}
  \setCJKmonofont{FandolSong-Regular}
  \setCJKfamilyfont{song}[BoldFont=FandolHei-Regular]{FandolSong-Regular}
  \setCJKfamilyfont{zhhei}{FandolHei-Regular}
  \setCJKfamilyfont{zhfs}{FandolFang-Regular}
}

\newcommand{\songti}{\CJKfamily{song}}
\newcommand{\heiti}{\CJKfamily{zhhei}}
\newcommand{\fangsong}{\CJKfamily{zhfs}}

\geometry{
  top=3.5cm,
  bottom=2.5cm,
  left=2.5cm,
  right=2.5cm,
  headheight=15pt,
  headsep=0.8cm,
  footskip=1.2cm
}

\setstretch{1.25}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
\setlist{nosep}
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{1}
\counterwithin{figure}{chapter}
\counterwithin{table}{chapter}
\counterwithin{equation}{chapter}
\renewcommand{\thefigure}{\arabic{chapter}.\arabic{figure}}
\renewcommand{\thetable}{\arabic{chapter}.\arabic{table}}
\renewcommand{\theequation}{\arabic{chapter}\hspace{0.12em}.\hspace{0.12em}\arabic{equation}}
\makeatletter
\def\tagform@#1{\maketag@@@{(\hspace{0.18em}#1\hspace{0.18em})}}
\makeatother
\DeclareCaptionLabelFormat{dmufigure}{图#2}
\DeclareCaptionLabelFormat{dmutable}{表#2}
\captionsetup{
  font={small},
  labelfont=normalfont,
  textfont=normalfont,
  justification=centering,
  singlelinecheck=false
}
\captionsetup[figure]{labelformat=dmufigure,labelsep=space}
\captionsetup[table]{labelformat=dmutable,labelsep=space}
\captionsetup[subfigure]{justification=centering,singlelinecheck=false}
\renewcommand{\contentsname}{目\quad 录}
\hypersetup{
  colorlinks=false,
  pdfborder={0 0 0},
  hypertexnames=false
}
\bookmarksetup{view={FitH 0}}
\ctexset{
  chapter = {
    name = {},
    number = \arabic{chapter},
    aftername = \quad,
    tocline = \arabic{chapter}\hspace{.5em}#2
  }
}

\titleformat{\chapter}[block]
  {\raggedright\heiti\zihao{-3}}
  {\thechapter}
  {1em}
  {}
\titlespacing*{\chapter}{0pt}{0pt}{1\baselineskip}

\titleformat{name=\chapter,numberless}[block]
  {\centering\heiti\zihao{-3}}
  {}
  {0pt}
  {}
\titlespacing*{name=\chapter,numberless}{0pt}{0pt}{1\baselineskip}

\makeatletter
\newcommand*\dmutocdottedline[5]{%
  \begingroup
  \renewcommand*\@dotsep{0.5}%
  \@dottedtocline{#1}{#2}{#3}{#4}{#5}%
  \endgroup
}
\renewcommand*\l@chapter[2]{%
  \ifnum \c@tocdepth > -1\relax
    \addpenalty{-\@highpenalty}%
    \vskip\z@
    {\songti\zihao{-4}\dmutocdottedline{0}{0.85cm}{0pt}{#1}{#2}}%
  \fi
}
\renewcommand*\l@section[2]{%
  \ifnum \c@tocdepth > 0\relax
    \begingroup
    \renewcommand\numberline[1]{##1\hspace{0.5em}}%
    {\songti\zihao{-4}\dmutocdottedline{1}{1.70cm}{0pt}{#1}{#2}}%
    \endgroup
  \fi
}
\renewcommand*\l@subsection[2]{%
  \ifnum \c@tocdepth > 1\relax
    \begingroup
    \renewcommand\numberline[1]{##1\hspace{0.5em}}%
    {\songti\zihao{-4}\dmutocdottedline{2}{2.55cm}{0pt}{#1}{#2}}%
    \endgroup
  \fi
}
\makeatother

\titleformat{\section}[block]
  {\heiti\zihao{4}}
  {\thesection}
  {1em}
  {}
\titlespacing*{\section}{0pt}{0.5\baselineskip}{0.5\baselineskip}

\titleformat{\subsection}[block]
  {\heiti\zihao{-4}}
  {\thesubsection}
  {1em}
  {}
\titlespacing*{\subsection}{0pt}{0.5\baselineskip}{0.5\baselineskip}

\titleformat{\subsubsection}[block]
  {\heiti\zihao{-4}}
  {\thesubsubsection}
  {1em}
  {}
\titlespacing*{\subsubsection}{0pt}{0.5\baselineskip}{0.5\baselineskip}

\fancypagestyle{dmu}{
  \fancyhf{}
  \fancyhead[C]{\songti\zihao{5} 大连海事大学航海学院本科毕业论文}
  \fancyfoot[C]{\songti\zihao{-5}\thepage}
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\footrulewidth}{0pt}
}

\fancypagestyle{plain}{
  \fancyhf{}
  \fancyhead[C]{\songti\zihao{5} 大连海事大学航海学院本科毕业论文}
  \fancyfoot[C]{\songti\zihao{-5}\thepage}
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\footrulewidth}{0pt}
}

\pagestyle{dmu}

\newcommand{\dmusetup}[2]{\expandafter\gdef\csname dmu@#1\endcsname{#2}}
\newcommand{\dmuget}[1]{\csname dmu@#1\endcsname}
\dmusetup{title}{大连海事大学航海学院本科毕业论文模板}
\dmusetup{titleen}{XeLaTeX Template for DMU Undergraduate Thesis}
\dmusetup{name}{张三}
\dmusetup{studentid}{22202XXXXX}
\dmusetup{college}{航海学院}
\dmusetup{majorclass}{航海技术2019-1}
\dmusetup{advisor}{李四  副教授}
\dmusetup{coadvisor}{}
\dmusetup{date}{2026年3月}

\newcommand{\fronttitle}[1]{%
  \par\begin{center}\heiti\zihao{-3}#1\end{center}\vspace{1em}%
}

\makeatletter
\newcommand{\dmusiglabel}[1]{%
  \settowidth{\@tempdima}{#1：}%
  \makebox[\@tempdima][l]{#1：}%
}
\newcommand{\dmudatelabel}[1]{%
  \settowidth{\@tempdima}{学生签名}%
  \settowidth{\@tempdimb}{学生签名：}%
  \makebox[\@tempdimb][l]{\hbox to \@tempdima{日\hfill 期}：}%
}
\newcommand{\dmusigblock}[1]{%
  \dmusiglabel{#1}\par
  \vspace{1.2em}
  \makebox[0pt][l]{\dmudatelabel{#1}\hspace{2.5em}年\hspace{1.9em}月\hspace{1.9em}日}\par
}

\makeatletter
\newcommand{\dmuanchor}[1]{%
  \Hy@raisedlink{\hyper@anchorstart{#1}\hyper@anchorend}%
}
\newcommand{\dmuaddchaptertoc}[2]{%
  \dmuanchor{#2}%
  \begingroup
  \let\Hy@writebookmark\@gobblefive
  \addcontentsline{toc}{chapter}{#1}%
  \endgroup
  \bookmark[dest=#2,level=0]{#1}%
}
\newcommand{\dmubookmark}[2]{%
  \dmuanchor{#2}%
  \bookmark[dest=#2,level=0]{#1}%
}
\RenewDocumentCommand{\pdfbookmark}{O{0}mm}{%
  \dmuanchor{#3}%
  \bookmark[dest=#3,level=#1]{#2}%
}
\makeatother

\newcommand{\englishfronttitle}[1]{%
  \par\begin{center}\bfseries\fontsize{15bp}{22bp}\selectfont #1\end{center}\vspace{1em}%
}

\newcommand{\bicaption}[2]{\caption{#1\\\textnormal{Fig.\thefigure\ #2}}}
\newcommand{\bitablecaption}[2]{\caption{#1\\\textnormal{Tab.\ \thetable\ #2}}}

\newcommand{\dmubibliographytitle}{%
  \cleardoublepage
  \dmuaddchaptertoc{参考文献}{front.bibliography}
  \fronttitle{参考文献}
}

\newcommand{\dmuappendixsetup}{%
  \appendix
  \ctexset{
    chapter = {
      name = {},
      number = 附录\Alph{chapter},
      aftername = \quad,
      tocline = 附录\Alph{chapter}\hspace{.5em}##2
    }
  }
  \titleformat{\chapter}[block]
    {\centering\heiti\zihao{-3}}
    {\thechapter}
    {1em}
    {}
  \renewcommand{\thechapter}{附录\Alph{chapter}}
  \renewcommand{\thefigure}{\Alph{chapter}\arabic{figure}}
  \renewcommand{\thetable}{\Alph{chapter}\arabic{table}}
  \renewcommand{\theequation}{\Alph{chapter}\arabic{equation}}
}

\endinput
