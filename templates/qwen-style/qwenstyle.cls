% qwenstyle.cls -- a Qwen-report-style class for arXiv technical reports
% Part of awesome-paper-template (2026). MIT licence (see LICENSE next to this file).
%
% Written from scratch. It does not contain code from Qwen's files or from the COLM style file;
% it reproduces the look of Qwen's reports, which are built on a modified COLM 2024 style:
% A4, Palatino, logo top left with an ISO date top right over a thin grey rule, a centred
% title and team line, a row of icon links, and a centred "Abstract" heading.
%
% Options: abstractbox  (abstract in an outlined box with a coloured label, the Tongyi look)
% Commands: \logo{...} \team{...} \affiliation{...} \reportdate{2026-12-12}
%           \addlink{\faGithub}{GitHub}{https://github.com/...}
% Colours:  qsgray, qslink, qsaccent, qsboxbg (fill of the abstractbox box)
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{qwenstyle}[2026/12/15 v1.2 awesome-paper-template]
\newif\ifqs@abstractbox
\DeclareOption{abstractbox}{\qs@abstractboxtrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}

\RequirePackage[a4paper, margin=2.5cm, headheight=24pt]{geometry}
\RequirePackage[T1]{fontenc}
\RequirePackage{tgpagella}    % Palatino text
\RequirePackage{mathpazo}     % Palatino maths
\RequirePackage[scale=0.9]{tgheros}  % sans
\RequirePackage{inconsolata}  % typewriter
\RequirePackage{microtype}
\RequirePackage{amsmath, amssymb}
\RequirePackage{graphicx, booktabs}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{fancyhdr}
\RequirePackage{fontawesome5}
\RequirePackage[most]{tcolorbox}
\RequirePackage{caption}

\definecolor{qsgray}{HTML}{4D4D4D}
\definecolor{qslink}{rgb}{0, 0, 0.5}
\definecolor{qsaccent}{HTML}{6630E3}
\colorlet{qsboxbg}{white}
\RequirePackage[colorlinks=true, citecolor=qslink, linkcolor=qslink, urlcolor=qslink]{hyperref}
\captionsetup{labelfont=bf, labelsep=colon, font=small}

% Report metadata
\newcommand\qs@logo{}
\newcommand\logo[1]{\renewcommand\qs@logo{#1}}
\newcommand\qs@team{}
\newcommand\team[1]{\renewcommand\qs@team{#1}}
\newcommand\qs@affil{}
\renewcommand\qs@affil{}
\newcommand\affiliation[1]{\renewcommand\qs@affil{#1}}
% Write the release date yourself: \today would print the compile date, and arXiv recompiles.
\newcommand\qs@date{\the\year-\two@digits{\the\month}-\two@digits{\the\day}}
\newcommand\reportdate[1]{\renewcommand\qs@date{#1}}
\newcommand\qs@links{}
\newcommand\addlink[3]{\g@addto@macro\qs@links{#1 & \textbf{#2} & \href{#3}{\texttt{#3}}\\}}

% First page: logo left, date right, grey rule. Later pages: page number only.
\fancypagestyle{qsfirst}{%
  \fancyhf{}%
  \fancyhead[L]{\qs@logo}%
  \fancyhead[R]{\textcolor{qsgray}{\qs@date}}%
  \fancyfoot[C]{\thepage}%
  \renewcommand{\headrulewidth}{1pt}%
  \renewcommand{\headrule}{{\color{qsgray}\hrule\@height\headrulewidth\@width\headwidth\vskip-\headrulewidth}}}
\fancypagestyle{qsplain}{\fancyhf{}\fancyfoot[C]{\thepage}\renewcommand{\headrulewidth}{0pt}}
\pagestyle{qsplain}

\renewcommand{\maketitle}{%
  \thispagestyle{qsfirst}%
  \begin{center}
    {\LARGE\bfseries \@title\par}
    \vskip 1.2em
    {\large\bfseries \qs@team\par}
    \ifx\qs@affil\@empty\else\vskip 0.3em{\qs@affil\par}\fi
    \ifx\qs@links\@empty\else
      \vskip 0.9em
      {\small\begin{tabular}{@{}c@{\hspace{0.5em}}l@{\hspace{0.8em}}l@{}}\qs@links\end{tabular}\par}%
    \fi
  \end{center}
  \vskip 0.6em\suppressfloats[t]}

\newtcolorbox{qs@absbox}{enhanced, colback=qsboxbg, colframe=qsaccent, boxrule=0.6pt, arc=3mm,
  left=4mm, right=4mm, top=3mm, bottom=3mm, before skip=0.4em, after skip=1em}
\renewenvironment{abstract}{%
  \ifqs@abstractbox
    \begin{qs@absbox}{\color{qsaccent}\bfseries\large Abstract\par}\vskip 0.5em\noindent\ignorespaces
  \else
    \begin{center}{\large\bfseries Abstract}\end{center}\vspace{-0.6em}%
    \begin{list}{}{\setlength{\leftmargin}{2.5em}\setlength{\rightmargin}{2.5em}}\item\relax\ignorespaces
  \fi}{%
  \ifqs@abstractbox\end{qs@absbox}\else\end{list}\vskip 0.8em\fi}
