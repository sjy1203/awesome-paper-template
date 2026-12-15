% metastyle.cls -- a Meta-FAIR-style preprint class, without Meta's logo or brand font
%
% Based on fairmeta.cls from https://github.com/facebookresearch/metapaired (MIT licence):
%   Copyright (c) Meta Platforms, Inc. and affiliates.
%   "A new style for FAIR pre-prints", Version 1.1, "Stripped to the minimum required"
% The MIT licence text is in LICENSE next to this file.
%
% Changes for awesome-paper-template (2026, also MIT):
%   - renamed the class; the logo is user supplied (\logo{...}); no Meta logo is included
%   - open fonts from TeX Live: Inter for the sans parts (Meta's reports use the proprietary
%     Optimistic typeface), Computer Modern for the body as in Meta's reports
%   - sans headings, sans bold and "Figure 1" captions in bold sans, as in Meta's arXiv reports
%   - options: logotopleft (logo above the title, the Llama 3 look), outline (white box with an accent frame, title outside
%     the box between two rules, the ByteDance Seed 2025 look), serifbold, twocolumn
%   - colours: \colorlet{msaccent}{...}, msbg, msfg, msboxbg (fill of the outline box) can be redefined in the preamble
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{metastyle}[2026/12/13 v1.0 awesome-paper-template, based on fairmeta.cls v1.1]
\newif\ifms@topleft
\newif\ifms@outline
\newif\ifms@serifbold
\DeclareOption{logotopleft}{\ms@toplefttrue}
\DeclareOption{outline}{\ms@outlinetrue}
\DeclareOption{serifbold}{\ms@serifboldtrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}

% Layout
\RequirePackage[margin=1in]{geometry}
\RequirePackage{placeins}
\RequirePackage{setspace}
\RequirePackage{etoolbox}
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{amsmath, amssymb}

% Fonts: Computer Modern body, Inter for sans
\RequirePackage[T1]{fontenc}
\RequirePackage{lmodern}
\RequirePackage[scale=0.92]{inter}
% inter.sty also switches the roman family; put Latin Modern back for the body text
\renewcommand{\rmdefault}{lmr}
\renewcommand{\ttdefault}{lmtt}
\renewcommand{\familydefault}{\rmdefault}
\RequirePackage{microtype}

% Colours (neutral defaults; change them in your preamble)
\RequirePackage[most]{tcolorbox}
\RequirePackage{xcolor}
\definecolor{msaccent}{HTML}{2563EB}
\definecolor{msfg}{HTML}{1C2B33}
\definecolor{msbg}{HTML}{F1F4F7}
\colorlet{msboxbg}{white}
\RequirePackage[colorlinks=true, allcolors=msaccent]{hyperref}

% Sans headings and bold, as in Meta's reports
\RequirePackage{titlesec}
\titleformat*{\section}{\Large\sffamily\bfseries}
\titleformat*{\subsection}{\large\sffamily\bfseries}
\titleformat*{\subsubsection}{\normalsize\sffamily\bfseries}
\titleformat*{\paragraph}{\normalsize\sffamily\bfseries}
\ifms@serifbold\else\DeclareTextFontCommand{\textbf}{\bfseries\sffamily}\fi

% Captions: "Figure 1" in bold sans, no colon
\RequirePackage{caption}
\captionsetup{labelfont={sf,bf}, labelsep=space, font=small}

% Authors, affiliations, infos (unchanged from fairmeta.cls)
\renewcommand\addtolist[5][]{
  \begingroup
    \if\relax#3\relax\def\sep{}\else\def\sep{#5}\fi
    \let\protect\@unexpandable@protect
    \xdef#3{\expandafter{#3}\sep #4[#1]{#2}}%
  \endgroup
}

\newcommand\authorlist{}
\newcommand\authorformat[2][]{{\sffamily\bfseries #2$^{#1}$}}
\renewcommand\author[2][]{\addtolist[#1]{#2}{\authorlist}{\authorformat}{, }}

\newcommand\affiliationlist{}
\newcommand\affiliationformat[2][]{{\normalsize $^{#1}$#2}}
\newcommand\affiliation[2][]{\addtolist[#1]{#2}{\affiliationlist}{\affiliationformat}{, }}

\newcommand\contributionlist{}
\newcommand\contributionformat[2][]{{\small $^{#1}$#2}}
\newcommand\contribution[2][]{\addtolist[#1]{#2}{\contributionlist}{\contributionformat}{, }}

\newcommand\metadatalist{}
\newcommand\metadataformat[2][]{{\small {\sffamily\bfseries #1:} #2}}
\newcommand\metadata[2][]{\addtolist[#1]{#2}{\metadatalist}{\metadataformat}{\par}}

\renewcommand{\abstract}[1]{\newcommand{\abstractlist}{{\color{msfg} #1}}}
\newcommand{\email}[1]{\href{mailto:#1}{\texttt{#1}}}

\renewcommand\date[1]{\metadata[Date]{#1}}
\newcommand\correspondence[1]{\metadata[Correspondence]{#1}}

\renewcommand{\title}[1]{\newcommand{\titlelist}{{\LARGE\sffamily\bfseries #1}}}

% Logo: \logo{\includegraphics[width=1.6cm]{logo.pdf}} or any TeX content
\newcommand\ms@logo{}
\newcommand\logo[1]{\renewcommand\ms@logo{#1}}

% Title box
\newcommand{\ms@boxcontent}{%
    \setlength{\parindent}{0cm}
    \setlength{\parskip}{0.5cm}
    {
      \setlength{\parskip}{0cm}
      \raggedright
      \ifms@topleft\ifx\ms@logo\@empty\else{\ms@logo\par}\vskip 0.35cm\fi\fi
      {\setstretch{1.4}\titlelist\par}
      \vskip 0.2cm
      \authorlist\par
      \vskip 0.2cm
      \affiliationlist\par
      \contributionlist\par
    }
    \abstractlist\par
    \vskip 0.3cm
    {\setlength{\parskip}{0cm}\ifdefempty{\metadatalist}{\vspace*{0.65cm}}{\metadatalist\par}}
}

\newcommand{\ms@filledbox}{%
  \tcbset{enhanced,frame hidden,left=0.5cm,right=0.5cm,top=0.5cm,bottom=0.5cm,arc=10pt,
    colback=msbg,before skip=0pt,grow to left by=1.5pt,grow to right by=1.5pt}
  \ifms@topleft\else\ifx\ms@logo\@empty\else
    \tcbset{overlay={\node[anchor=south east, at=(frame.south east), xshift=-0.5cm, yshift=0.5cm]{\ms@logo};}}
  \fi\fi
  \begin{tcolorbox}\ms@boxcontent\end{tcolorbox}
  \tcbset{reset}\FloatBarrier
}

% outline: title and authors centred between two accent rules, abstract and metadata in an outlined box
\newcommand{\ms@outlinebox}{%
  {\ifx\ms@logo\@empty\else\noindent\ms@logo\par\vskip 0.5cm\fi}
  {\color{msaccent}\hrule height 0.5pt}\vskip 0.35cm
  {\centering{\setstretch{1.3}\titlelist\par}}
  \vskip 0.3cm{\color{msaccent}\hrule height 0.5pt}\vskip 0.4cm
  {\centering\authorlist\par\vskip 0.15cm\affiliationlist\par\contributionlist\par}
  \vskip 0.5cm
  \begin{tcolorbox}[enhanced,colback=msboxbg,colframe=msaccent,boxrule=0.5pt,arc=2.5mm,
      left=0.45cm,right=0.45cm,top=0.35cm,bottom=0.35cm,before skip=0pt]
    \setlength{\parindent}{0cm}\setlength{\parskip}{0.3cm}
    {\color{msaccent}\sffamily\bfseries\large Abstract\par}
    \abstractlist\par
    {\setlength{\parskip}{0cm}\ifdefempty{\metadatalist}{}{\vskip 0.2cm\metadatalist\par}}
  \end{tcolorbox}
  \FloatBarrier
}

\newcommand{\mymaketitle}{\ifms@outline\ms@outlinebox\else\ms@filledbox\fi}

\if@twocolumn
\renewcommand{\maketitle}{\twocolumn[\mymaketitle\vskip 0.38cm]}
\else
\renewcommand{\maketitle}{\mymaketitle\suppressfloats[t]}
\fi

% Appendix helper, as in Meta's reports
\newcommand{\beginappendix}{\clearpage\appendix}
