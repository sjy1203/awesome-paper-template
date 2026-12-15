%%%%%%%%%
% dmstyle.cls -- a logo-free, brand-free version of the Google DeepMind report class
%
% Adapted for awesome-paper-template (2026) from googledeepmind.cls v0.4, which ships
% in the arXiv TeX source of the Gemma 3 Technical Report (arXiv:2503.19786).
% Original header, kept as required by the licence:
%   "Basic style file for Google DeepMind open-access papers, internal reports, and
%    unpublished papers."  DeepMind, London, 2019.
%   Version history: v0.1, December 2018 - Initial version for testing ...
%                    v0.4, Sept 2023 - Update to Google DeepMind unit
%
% Licence: This template is released under the Creative Commons licence
% Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)
% https://creativecommons.org/licenses/by-sa/4.0/
% The licence covers this file only. It does not cover any company logo or trademark,
% and none is included here.
%
% Changes from the original (awesome-paper-template):
%   - renamed the class; removed the Google DeepMind logo, name, address and copyright text;
%     added \organization, \orgaddress, \logofile, \titlecolor
%   - new options: palatino, lmodern (body font), centertitle, abstractheading, plainabstract
%   - fixed the "Pckage" typo in the section banner below (the typo is how the original is
%     recognised in other labs' class files)
%
% Usage:
%   \documentclass[11pt, a4paper, logo, twocolumn, copyright, nonumbering, internal,
%                  palatino|lmodern, centertitle, abstractheading, plainabstract]{dmstyle}
%%%%%%%%%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{dmstyle}[2026/12/13 v1.0 awesome-paper-template, based on googledeepmind.cls v0.4]

%%======== Package options and base class ========
\RequirePackage{xifthen}
\newboolean{nonumbering}
\newboolean{logo}
\newboolean{address}
\newboolean{copyright}
\newboolean{internal}
\newboolean{dm@palatino}
\newboolean{dm@lmodern}
\newboolean{dm@centertitle}
\newboolean{dm@abstractheading}
\newboolean{dm@plainabstract}
\DeclareOption{nonumbering}{\setboolean{nonumbering}{true}}
\DeclareOption{logo}{\setboolean{logo}{true}}
\DeclareOption{address}{\setboolean{address}{true}}
\DeclareOption{copyright}{\setboolean{copyright}{true}}
\DeclareOption{internal}{\setboolean{internal}{true}}
\DeclareOption{palatino}{\setboolean{dm@palatino}{true}}
\DeclareOption{lmodern}{\setboolean{dm@lmodern}{true}}
\DeclareOption{centertitle}{\setboolean{dm@centertitle}{true}}
\DeclareOption{abstractheading}{\setboolean{dm@abstractheading}{true}\setboolean{dm@plainabstract}{true}}
\DeclareOption{plainabstract}{\setboolean{dm@plainabstract}{true}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions
\LoadClass{extarticle}

%%======== Packages Required ========
\AtEndOfClass{\RequirePackage[tracking=smallcaps]{microtype}}
\RequirePackage[utf8]{inputenc}
\RequirePackage[english]{babel}
\RequirePackage{amsthm, amsmath, amsfonts, amssymb}
\RequirePackage{cmap}
\RequirePackage[T1]{fontenc}
\RequirePackage{url}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage[colorlinks=true, allcolors=blue]{hyperref}
\RequirePackage{pifont}
\RequirePackage{textcomp}
\RequirePackage[overload]{textcase}
\RequirePackage{graphicx}
\RequirePackage{colortbl}
\RequirePackage{booktabs}
\RequirePackage{changepage}
\RequirePackage{enumitem}
\RequirePackage{tabularx}
\RequirePackage{datetime}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\setlist[itemize]{noitemsep}
\setlist[enumerate]{noitemsep}
\RequirePackage[explicit]{titlesec}
\RequirePackage{bibentry}
\RequirePackage{caption}
\RequirePackage{needspace}
\RequirePackage{tikz}

%%======== Fonts ========
% Default: XCharter (an open Bitstream Charter), as in the original class.
% palatino: Palatino text (the DeepSeek-style variant); lmodern: Latin Modern (the NVIDIA-style variant).
\ifthenelse{\boolean{dm@palatino}}{%
  \RequirePackage{mathpazo}%
}{\ifthenelse{\boolean{dm@lmodern}}{%
  \RequirePackage{lmodern}%
}{%
  \RequirePackage{XCharter}%
  \RequirePackage[xcharter,bigdelims,vvarbb]{newtxmath}%
}}
\ifthenelse{\boolean{dm@lmodern}}{}{\RequirePackage[scaled=1.1]{zlmtt}}

%%======== Margins and column spacing ========
\RequirePackage[left=2.2cm,%
right=2.2cm,%
top=3cm,%
bottom=3cm,%
headheight=40pt,%
headsep=20pt,%
a4paper]{geometry}%
\setlength{\columnsep}{15pt}
\setlength{\parskip}{0.5\baselineskip}

%% Fonts and styles
\newcommand{\dm@titlecolor}{black}
\newcommand{\titlecolor}[1]{\renewcommand{\dm@titlecolor}{#1}}
\newcommand{\headerfont}{\normalfont\sffamily\fontsize{8}{10}\selectfont}
\newcommand{\titlefont}{\color{\dm@titlecolor}\normalfont\bfseries\fontsize{21}{23}\selectfont}
\newcommand{\datesfont}{\normalfont\sffamily\itshape\fontsize{8}{10}\selectfont}
\newcommand\urlheaderfont{\color{blue}\fontsize{8}{10}\selectfont}
\ifthenelse{\boolean{dm@plainabstract}}{%
  \newcommand{\absfont}{\linespread{1.2}\fontsize{10}{12}\selectfont}}{%
  \newcommand{\absfont}{\bfseries\linespread{1.2}\fontsize{10}{12}\selectfont}}
\newcommand{\keywordsfont}{\itshape\linespread{1.2}\fontsize{11}{12}\selectfont}
\newcommand{\footerfont}{\color{black}\normalfont\fontsize{8}{10}\selectfont}
\newcommand{\headingfont}{\color{black}\bfseries\fontsize{13}{14}\selectfont}

\newcommand{\keywords}[1]{\def\@keywords{#1}}
\newtoks\correspondingauthor
\newtoks\paperurl
\newtoks\reportnumber

\newtoks\authfootnote
\newcommand\authfootnotemark[1]{$^\mathrm{#1}$}
\newcommand\authfootnotetext[2]{\authfootnote{\authfootnotemark{#1}#2}}

% Organisation, address and logo (were hard-coded to Google DeepMind in the original)
\newcommand{\dm@organization}{Your Organization}
\newcommand{\organization}[1]{\renewcommand{\dm@organization}{#1}}
\newcommand{\dm@orgaddress}{Street, City, Country}
\newcommand{\orgaddress}[1]{\renewcommand{\dm@orgaddress}{#1}}
\newcommand{\dm@logofile}{}
\newcommand{\logofile}[1]{\renewcommand{\dm@logofile}{#1}}
\newcommand{\dm@logowidth}{90pt}
\newcommand{\logowidth}[1]{\renewcommand{\dm@logowidth}{#1}}
% Placeholder used when the logo option is on but no \logofile is given
\newcommand{\dm@placeholderlogo}{%
  \tikz[baseline=-0.6ex]{\node[draw=gray!70, rounded corners=2pt, inner xsep=6pt, inner ysep=3pt,
    font=\sffamily\bfseries\fontsize{9}{9}\selectfont, text=gray]{YOUR LOGO};}}

% ISO-8601 date format; fix it with \renewcommand{\today}{2026-01-31}
\newdateformat{monthyeardate}{\THEYEAR-\THEMONTH-\THEDAY}

\setcounter{secnumdepth}{3}
\ifthenelse{\boolean{nonumbering}}{\setcounter{secnumdepth}{0}}{}

%%========  Author and affiliation ========
\RequirePackage{authblk}
\setcounter{Maxaffil}{0}
\setlength{\affilsep}{0.2em}
\renewcommand\Authfont{\normalfont\bfseries\fontsize{9}{13}\selectfont}
\renewcommand\Affilfont{\normalfont\fontsize{8}{10}\selectfont}
\renewcommand\AB@affilsepx{, \protect\Affilfont}
\renewcommand\Authands{ and }

\newcommand{\internalonly}{Confidential -- \dm@organization, do not share or forward externally.}
\newcommand{\copyrightext}{\footerfont \textcopyright\, \the\year{} \dm@organization. All rights reserved}

%%======== Header and Footer Content ========
\pagestyle{fancy}
\fancypagestyle{firststyle}{
  \fancyhead[L]{%
    \ifthenelse{\boolean{logo}}{%
      \ifx\dm@logofile\@empty\dm@placeholderlogo\else\includegraphics[width=\dm@logowidth]{\dm@logofile}\fi
    }{}%
  }
  \fancyhead[R]{%
    \ifdefined\paperurl
    \if\relax\the\paperurl\relax \else
      \href{\the\paperurl}{\urlheaderfont \itshape \the\paperurl}\\ \fi
    \else \fi
    {\footerfont\itshape\monthyeardate\today}%
  }
  \fancyhead[C]{}
  \fancyfoot[L]{%
    \ifdefined\authfootnote\footerfont{\the\authfootnote \\}\fi
    \ifdefined\correspondingauthor
    \if\relax\the\correspondingauthor\relax
    \else \footerfont\itshape {Corresponding author(s): \the\correspondingauthor \\} \fi
    \else \fi
    \ifthenelse{\boolean{internal}}{\footerfont \internalonly \\}{\footerfont\bfseries\relax}%
    \ifthenelse{\boolean{address}}{\itshape\footerfont \dm@orgaddress \\}{}%
    \ifthenelse{\boolean{copyright}}{\copyrightext}{}%
  }
  \fancyfoot[R]{%
    \ifthenelse{\boolean{internal}}{%
    \ifdefined\reportnumber
    \if\relax\the\reportnumber\relax
    \else \footerfont\itshape {\footerfont \bfseries \dm@organization{} Technical Report \the\reportnumber} \fi
    \else \fi
    }{\footerfont\bfseries\relax}%
  }
  \fancyfoot[C]{\footerfont\bfseries\relax}}

% Pages 2 onwards
\fancyhead[L,R]{}
\fancyhead[C]{\footerfont \@title}
\fancyfoot[C]{}
\fancyfoot[L]{%
  \ifthenelse{\boolean{internal}}{\footerfont \internalonly\newline
    \ifdefined\reportnumber
    \if\relax\the\reportnumber\relax
    \else \footerfont {\dm@organization{} TR \the\reportnumber} \fi
    \else \fi}{\footerfont\bfseries\relax}%
}
\fancyfoot[R]{\footerfont \thepage}

\renewcommand{\headrulewidth}{1pt}
\renewcommand{\footrulewidth}{1pt}
\let\DefaultHeadRule\headrule
\let\DefaultFootRule\footrule
\renewcommand{\headrule}{\color{gray}\DefaultHeadRule}
\renewcommand{\footrule}{\textcolor{gray}{\DefaultFootRule}}

%%========  Bibliography ========
\addto{\captionsenglish}{\renewcommand{\refname}{References}}
\newcommand{\citeas}[1]{\Needspace*{8\baselineskip}\noindent\bibentry{#1}}

%%======== Abstract and title ========
\def\xabstract{abstract}
\long\def\abstract#1\end#2{\def\two{#2}\ifx\two\xabstract
  \long\gdef\theabstract{\ignorespaces#1}
  \def\go{\end{abstract}}\else
\typeout{^^J^^J PLEASE DO NOT USE ANY \string\begin\space \string\end^^J
  COMMANDS WITHIN ABSTRACT^^J^^J}#1\end{#2}
\gdef\theabstract{\vskip12pt BADLY FORMED ABSTRACT: PLEASE DO
NOT USE {\tt\string\begin...\string\end} COMMANDS WITHIN
THE ABSTRACT\vskip12pt}\let\go\relax\fi
\go}

\newcommand{\abscontent}{%
  \ifthenelse{\boolean{dm@abstractheading}}{%
    \centerline{\fontsize{15pt}{14pt}\selectfont\textbf{Abstract}}\vspace{2ex}}{}%
  \noindent
  \parbox{\dimexpr\linewidth}{\absfont \theabstract}
  \@ifundefined{@keywords}{}{%
    \vskip1em \noindent \keywordsfont  Keywords: \@keywords}%
}

\newcommand{\dm@titleblock}{%
  \ifthenelse{\boolean{dm@centertitle}}{%
    \begin{center}
      {\titlefont \@title\par}%
      \vskip11pt
      {\@author\par}%
      \vskip20pt
    \end{center}}{%
    \begin{adjustwidth}{0pt}{24pt}
      \begin{flushleft}
        {\raggedright \titlefont \@title\par}%
        \vskip11pt
        {\raggedright \@author\par}%
        \vskip20pt
      \end{flushleft}
    \end{adjustwidth}}%
}

\if@twocolumn
\renewcommand{\maketitle}{%
  \twocolumn[\dm@titleblock\abscontent\vskip20pt]%
  \thispagestyle{firststyle}\suppressfloats[t]}
\else
\renewcommand{\maketitle}{\bgroup\setlength{\parindent}{0pt}\dm@titleblock\egroup
  {\abscontent}%
  \thispagestyle{firststyle}\suppressfloats[t]}
\fi

\titleformat{\section}{\large\bfseries\headingfont}{\thesection.}{0.5em}{#1}[]
\titleformat{name=\section,numberless}{\large\bfseries\headingfont}{}{0em}{#1}[]
\titleformat{\subsection}{\bfseries}{\thesubsection.}{0.5em}{#1}[]
\titleformat{\subsubsection}{\bfseries\itshape}{\thesubsubsection.}{0.5em}{#1}[]
\titlespacing*{\section}{0pc}{3ex plus4pt minus3pt}{5pt}
\titlespacing*{\subsection}{0pc}{2.5ex plus3pt minus2pt}{2pt}
\titlespacing*{\subsubsection}{0pc}{2ex plus2.5pt minus1.5pt}{2pt}

%%======== Captions: "Figure 1 | ..." ========
\DeclareCaptionLabelSeparator{pipe}{ $\vert$ }
\captionsetup{labelfont={}, figurename=Figure, labelsep=pipe, singlelinecheck=off}

\newcommand{\CellWithForceBreak}[2][c]{\begin{tabular}[#1]{@{}c@{}}#2\end{tabular}}
