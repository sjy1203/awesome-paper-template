\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ernie}[2026/12/17 v2.8 ERNIE technical reports and research papers]
% Types:   report (default): cover page, contents page, back-references in the bibliography.
%          conference: research papers and arXiv versions of conference papers; the text starts on page 1.
% Options: pagella (default) or times body text; toc / notoc and backrefs / nobackrefs override the type;
%          noalgorithm leaves the algorithm float to another package.
% Colours, table marks, plot styles and contributor lists are in ernie-kit.sty, which also works inside
% conference templates.
% The ERNIE wordmark is not included: put your own logo at logos/ernie.pdf (or .png); without one a
% YOUR LOGO placeholder is shown and the report cover watermark is omitted.
\newif\ifernie@report
\ernie@reporttrue
\DeclareOption{report}{\ernie@reporttrue}
% (not "paper": geometry would read a global option of that name as its paper key)
\DeclareOption{conference}{\ernie@reportfalse}
\def\ernie@font{pagella}
\DeclareOption{times}{\def\ernie@font{times}}
\DeclareOption{pagella}{\def\ernie@font{pagella}}
\let\ernie@toc\@empty
\DeclareOption{toc}{\def\ernie@toc{1}}
\DeclareOption{notoc}{\def\ernie@toc{0}}
\let\ernie@backref\@empty
\DeclareOption{backrefs}{\def\ernie@backref{1}}
\DeclareOption{nobackrefs}{\def\ernie@backref{0}}
\newif\ifernie@algorithm
\ernie@algorithmtrue
\DeclareOption{noalgorithm}{\ernie@algorithmfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\ifx\ernie@toc\@empty\ifernie@report\def\ernie@toc{1}\else\def\ernie@toc{0}\fi\fi
\ifx\ernie@backref\@empty\ifernie@report\def\ernie@backref{1}\else\def\ernie@backref{0}\fi\fi
\LoadClass[11pt,a4paper]{article}
\def\ernie@times{times}
\RequirePackage[a4paper,left=25mm,right=25mm,top=26mm,bottom=24mm,headheight=15pt,headsep=19pt,footskip=31pt]{geometry}
\RequirePackage[table]{xcolor}
\RequirePackage[T1]{fontenc}
% Keep the original Times cover and math. The body selects Pagella via T1/qpl.
\RequirePackage{newtxtext}
\IfFileExists{sourcesans.sty}
  {\RequirePackage[scaled=1.01]{sourcesans}}
  {\RequirePackage[scaled=1.01]{sourcesanspro}}
% Load amsthm before newtxmath; both provide \openbox.
\RequirePackage{amsmath,amsthm,newtxmath}
\RequirePackage{microtype}
\RequirePackage{array,booktabs}
\RequirePackage{float,caption}
\RequirePackage{fancyhdr,tcolorbox}
\RequirePackage[authoryear,round]{natbib}
\RequirePackage{xurl}
\def\ernie@sb{\fontseries{sb}\selectfont}
\RequirePackage{ernie-kit}
\if1\ernie@backref\PassOptionsToPackage{backref=page}{hyperref}\fi
\RequirePackage{hyperref}
\RequirePackage{bookmark}
\RequirePackage{needspace}
\AddToHook{cmd/section/before}{\Needspace{4.5\baselineskip}}
\AddToHook{cmd/subsection/before}{\Needspace{3.5\baselineskip}}

\graphicspath{{figures/}{logos/}}
% The metadata-aware hyperref driver does not support the legacy psdextra key.
\IfDocumentMetadataF{\hypersetup{psdextra}}
\hypersetup{pdfencoding=auto,colorlinks,linkcolor=Reference,citecolor=Reference,urlcolor=Azure,
  bookmarksnumbered=true,bookmarksopen=true,bookmarksopenlevel=1,pdfdisplaydoctitle=true,pdflang=en-US}
\pdfstringdefDisableCommands{\def\and{, }\def\\{ }}

\newif\iferniemotif
\erniemotiftrue
\newcommand{\erniepublication}{}
\newcommand{\ernieorg}{}
\newcommand{\ernietype}{}
\newcommand{\erniedate}{}
\newcommand{\ernieversion}{}
\newcommand{\erniepartner}{}
\newcommand{\ernie@reportlogo}{auto}
\newcommand{\ernieshort}{}
\newcommand{\ernieproject}{}
\newcommand{\erniecode}{}
\newcommand{\ernieinternnote}{Work done during an internship at Baidu.}
\pgfkeys{/ernie/.is family,/ernie,
  partner-logo/.store in=\erniepartner, running-title/.store in=\ernieshort,
  report-logo/.is choice,
  report-logo/auto/.code={\def\ernie@reportlogo{auto}},
  report-logo/symbol/.code={\def\ernie@reportlogo{symbol}},
  report-logo/full/.code={\def\ernie@reportlogo{full}},
  publication/.store in=\erniepublication,
  series/.store in=\ernieorg, paper-type/.store in=\ernietype,
  date/.store in=\erniedate, version/.store in=\ernieversion,
  project-url/.store in=\ernieproject, code-url/.store in=\erniecode,
  intern-note/.store in=\ernieinternnote, motif/.is if=erniemotif,
  subject/.code={\hypersetup{pdfsubject={#1}}},
  keywords/.code={\hypersetup{pdfkeywords={#1}}}}
\newcommand{\ERNIEsetup}[1]{\pgfkeys{/ernie/.cd,#1}}
\urlstyle{same}
\setcitestyle{aysep={,},citesep={;},yysep={;}}
\setlength{\bibsep}{5pt plus 1pt minus 1pt}
\setlength{\bibhang}{1.4em}
\renewcommand{\bibfont}{\fontsize{10}{12.5}\selectfont}
\renewcommand{\bibsection}{\section*{References}\pdfbookmark[1]{References}{refs}}

\linespread{1.035}
\raggedbottom
\setlength{\parindent}{0pt}
\setlength{\parskip}{4.4pt plus .8pt minus .5pt}
\setlength{\emergencystretch}{1.45em}
\widowpenalty=9000
\clubpenalty=9000
\displaywidowpenalty=9000
\setlength{\textfloatsep}{14pt plus 3pt minus 2pt}
\setlength{\floatsep}{14pt plus 3pt minus 2pt}
\setlength{\intextsep}{11pt plus 2pt minus 2pt}
\setlength{\@fptop}{0pt}
\setlength{\@fpsep}{16pt plus 4pt}
\setlength{\@fpbot}{0pt plus 1fil}
\renewcommand{\topfraction}{.94}
\renewcommand{\bottomfraction}{.78}
\renewcommand{\textfraction}{.06}
\renewcommand{\floatpagefraction}{.78}
\setcounter{topnumber}{3}
\setcounter{bottomnumber}{2}
\setcounter{totalnumber}{4}

% Body typography is independent of the masthead and the benchmark cover.
\definecolor{ernieBodyRef}{HTML}{26476C}
\definecolor{ernieBodyRule}{HTML}{363C44}
\hypersetup{linkcolor=ernieBodyRef,citecolor=ernieBodyRef,urlcolor=ernieBodyRef}
\newcommand{\ernie@normal}{%
  \@setfontsize\normalsize{10.3}{12.4}%
  \abovedisplayskip 9pt plus 2pt minus 4pt\belowdisplayskip\abovedisplayskip
  \abovedisplayshortskip 2pt plus 2pt\belowdisplayshortskip 5pt plus 2pt minus 2pt
  \let\@listi\@listI}
\newcommand{\ernie@small}{%
  \ernie@frontsmall
  \@setfontsize\small{9.35}{11.4}}
\newcommand{\ernie@fronttype}{%
  \let\rmdefault\ernie@frontrm
  \let\bfdefault\ernie@frontbf
  \let\normalsize\ernie@frontnormal
  \let\small\ernie@frontsmall
  \linespread{1.035}\normalfont\normalsize
  \setlength{\parskip}{4.4pt}%
  \hypersetup{linkcolor=Reference,citecolor=Reference,urlcolor=Azure}}
\AddToHook{begindocument/end}{%
  \let\ernie@frontrm\rmdefault
  \let\ernie@frontbf\bfdefault
  \let\ernie@frontnormal\normalsize
  \let\ernie@frontsmall\small
  \ifx\ernie@font\ernie@times\else
    \renewcommand{\rmdefault}{qpl}%
  \fi
  \renewcommand{\bfdefault}{b}%
  \let\normalsize\ernie@normal
  \let\small\ernie@small
  \linespread{1}\normalfont\normalsize
  \setlength{\parskip}{4.4pt plus .45pt minus .35pt}}
\AddToHook{env/titlepanel/begin}{\ernie@fronttype}

% Use the kernel sectioning commands for labelled and tagged documents.
\renewcommand\@seccntformat[1]{\csname the#1\endcsname\hspace{.7em}}
\renewcommand\section{\@startsection{section}{1}{\z@}{-11pt plus -2pt minus -2pt}{3pt}%
  {\normalfont\bfseries\fontsize{12.5}{16}\selectfont\color{black}}}
\renewcommand\subsection{\@startsection{subsection}{2}{\z@}{-8pt plus -2pt}{2pt}%
  {\normalfont\bfseries\fontsize{10.8}{14}\selectfont\color{black}}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}{-7pt plus -2pt}{1pt}%
  {\normalfont\bfseries\fontsize{10.3}{13.3}\selectfont\color{black}}}
\renewcommand\paragraph{\@startsection{paragraph}{4}{\z@}{-2pt plus -1pt}{-.5em}%
  {\normalfont\bfseries\color{black}}}

% The automatic contents page follows the title panel. Only its links are black.
\if1\ernie@toc
  \setcounter{tocdepth}{3}
  \hypersetup{bookmarksdepth=3}
\else
  \setcounter{tocdepth}{2}
  \ifernie@report\hypersetup{bookmarksdepth=3}\fi
\fi
\newcommand\ernie@tocline[7]{% level, indent, number width, gap, type, title, page
  \ifnum\c@tocdepth<#1\relax\else
    \ifnum#1=1\relax\addpenalty\@secpenalty\Needspace{2.8\baselineskip}\fi
    \par\addvspace{#4}%
    \begingroup
      \normalfont#5\selectfont
      \leftskip#2\relax\rightskip 2.65em plus 2em\relax
      \parfillskip-2.65em\relax\interlinepenalty\@M\hyphenpenalty\@M
      \@tempdima#3\relax\advance\leftskip\@tempdima
      \leavevmode\null\nobreak\hskip-\@tempdima
      {#6}\nobreak\hskip.55em\relax
      \ifnum#1=1\relax\hfill\else
        {\color{black!65}\leaders\hbox to .56em{\hss.\hss}\hfill}%
      \fi
      \nobreak\hb@xt@1.7em{\hfil#7}\par
    \endgroup
  \fi}
\newcommand\ernie@tocappendix{\par\addvspace{12pt}\penalty\@M}
\g@addto@macro\appendix{\addtocontents{toc}{\protect\ernie@tocappendix}}
\newcommand\ernie@contents{%
  \begingroup
    \normalfont\normalsize\color{black}\parskip\z@\parindent\z@
    \hypersetup{linktoc=all,linkcolor=black}%
    \renewcommand\numberline[1]{\hb@xt@\@tempdima{##1\hfil}}%
    \renewcommand*\l@section[2]{%
      \ernie@tocline{1}{0pt}{1.85em}{8.4pt}{\fontsize{10.8}{14}\bfseries}{##1}{##2}}%
    \renewcommand*\l@subsection[2]{%
      \ernie@tocline{2}{19.6pt}{2.85em}{3pt}{\fontsize{10.3}{13.3}}{##1}{##2}}%
    \renewcommand*\l@subsubsection[2]{%
      \ernie@tocline{3}{47.6pt}{3.45em}{2.45pt}{\fontsize{10}{13}}{##1}{##2}}%
    \renewcommand\section{\@startsection{section}{1}{\z@}{-10pt}{6pt}%
      {\normalfont\bfseries\fontsize{14}{17}\selectfont\color{black}}}%
    \pdfbookmark[1]{\contentsname}{ernie-contents}\tableofcontents
  \endgroup}
\if1\ernie@toc\AddToHook{env/titlepanel/after}{\clearpage\ernie@contents\clearpage}\fi

% Back-references (type report, or option backrefs): "Cited on pages 3 and 7." after each reference
\newcommand\ernie@backreffont{\fontsize{8.6}{10.5}\selectfont\color{Slate}}
\if1\ernie@backref
  \AtBeginDocument{%
    \renewcommand*{\backrefalt}[4]{\ifcase#1\or{\ernie@backreffont Cited on page~#2.}\else
      {\ernie@backreffont Cited on pages~#2.}\fi}%
    \renewcommand*{\backreftwosep}{ and~}\renewcommand*{\backreflastsep}{, and~}}
\fi
\newenvironment{contributions}
  {\begin{enumerate}\setlength{\itemsep}{1pt}\setlength{\parsep}{0pt}}
  {\end{enumerate}}

% Keep the standalone ernie-kit styling independent of the document class.
\renewcommand{\thd}[1]{{\rmfamily\bfseries\color{black}#1}}
\renewcommand{\subhead}[1]{{\rmfamily\mdseries\color{black}#1}}

\newcommand{\appentry}[2]{%
  \hyperref[#1]{\makebox[\linewidth][l]{%
    \color{black}\makebox[2.48em][l]{\bfseries\ref*{#1}}%
    #2\hfill\pageref*{#1}}}}
\newenvironment{appendixguide}
  {\par\begingroup\rmfamily\fontsize{9}{11.2}\selectfont
   \setlength{\tabcolsep}{0pt}\renewcommand{\arraystretch}{1.14}%
   \arrayrulecolor{black!55}\noindent
   \begin{tabular*}{\linewidth}{@{\extracolsep{\fill}}p{.309\linewidth}p{.309\linewidth}p{.309\linewidth}@{}}
   \toprule[.55pt]}
  {\bottomrule[.55pt]\end{tabular*}\par\arrayrulecolor{ernieBodyRule}\endgroup}

\newcommand{\fs@erniealgorithm}{%
  \fs@ruled
  \def\@fs@pre{{\color{ernieBodyRule}\hrule height .55pt}\kern 3.5pt}%
  \def\@fs@mid{\kern 3pt{\color{black!52}\hrule height .42pt}\kern 3pt}%
  \def\@fs@post{\kern 3pt{\color{ernieBodyRule}\hrule height .55pt}}}
% The algorithm float is set up at \begin{document}, so packages loaded after ernie are seen:
% algorithm2e keeps its own environment, algorithm.sty gets the ERNIE rules.
\AtBeginDocument{%
  \ifernie@algorithm\@ifpackageloaded{algorithm2e}{}{%
    \@ifundefined{algorithm}
      {\floatstyle{erniealgorithm}\newfloat{algorithm}{tbp}{loa}\floatname{algorithm}{Algorithm}}
      {\@ifpackageloaded{algorithm}{\floatstyle{erniealgorithm}\restylefloat{algorithm}}{}}%
    \floatstyle{plain}%
    \captionsetup*[algorithm]{position=top,font=detail,labelfont=brand,labelsep=colon}%
    \providecommand*{\algorithmautorefname}{Algorithm}}\fi}
\DeclareCaptionFont{detail}{\fontsize{9.35}{11.4}\selectfont}
\DeclareCaptionFont{brand}{\rmfamily\bfseries\color{black}}
\captionsetup{font=detail,labelfont=brand,labelsep=colon,skip=5pt,singlelinecheck=false}
\captionsetup[table]{position=top}
\captionsetup[figure]{position=bottom}
\renewcommand{\arraystretch}{1.12}
\arrayrulecolor{ernieBodyRule}
\setlength{\heavyrulewidth}{.8pt}
\setlength{\lightrulewidth}{.43pt}
\setlength{\cmidrulewidth}{.37pt}

\newcommand{\inst}[1]{\textcolor{Azure}{\textsuperscript{\bfseries #1}}\,}
\newcommand{\rolelabel}[2]{\textcolor{Azure}{\ensuremath{^{#1}}}\hspace{.19em}\textbf{#2}}
\ExplSyntaxOn
\seq_new:N \g_ernie_people_seq
\seq_new:N \g_ernie_affiliations_seq
\seq_new:N \g_ernie_contacts_seq
\tl_new:N \g_ernie_names_tl
\bool_new:N \g_ernie_intern_bool
\clist_new:N \l_ernie_roles_clist
\clist_new:N \l_ernie_marks_clist
\tl_new:N \l_ernie_rows_tl
\box_new:N \l_ernie_fit_box
\cs_new_protected:Npn \ernie_contact:nnn #1#2#3
  {
    \mbox{\rolelabel{#1}{#2}
      \tl_if_blank:nF {#3} {\hspace{.55em}\href{mailto:#3}{\nolinkurl{#3}}}}
  }
\cs_new_protected:Npn \ernie_role:nnn #1#2#3
  {
    \clist_put_right:Nn \l_ernie_roles_clist {#1}
    \seq_gput_right:Nn \g_ernie_contacts_seq {\ernie_contact:nnn{#1}{#2}{#3}}
  }
\keys_define:nn {ernie/author}
  {
    lead .code:n = {\ernie_role:nnn{*}{Project~lead}{#1}},
    lead .default:n = {},
    corresponding .code:n = {\ernie_role:nnn{\dagger}{Corresponding~author}{#1}},
    corresponding .default:n = {},
    intern .code:n = {
      \clist_put_right:Nn \l_ernie_roles_clist {\ddagger}
      \bool_gset_true:N \g_ernie_intern_bool },
    intern .value_forbidden:n = true
  }
\NewDocumentCommand{\ERNIEaffiliation}{m}
  {\seq_gput_right:Nn \g_ernie_affiliations_seq {#1}}
\NewDocumentCommand{\ERNIEauthor}{O{}mm}
  {
    \clist_clear:N \l_ernie_roles_clist
    \keys_set:nn {ernie/author}{#1}
    \seq_gput_right:Nx \g_ernie_people_seq {
       \exp_not:N \ernie_person:nnn
         {\exp_not:n{#2}}{\exp_not:n{#3}}{\exp_not:V\l_ernie_roles_clist}}
    \tl_if_empty:NF \g_ernie_names_tl {\tl_gput_right:Nn \g_ernie_names_tl {,~}}
    \tl_gput_right:Nn \g_ernie_names_tl {#2}
  }
\cs_new_protected:Npn \ernie_person:nnn #1#2#3
  {
    \clist_clear:N \l_ernie_marks_clist
    \int_compare:nNnT {\seq_count:N \g_ernie_affiliations_seq} > {1}
      {\clist_set:Nn \l_ernie_marks_clist {#2}}
    \clist_put_right:Nn \l_ernie_marks_clist {#3}
    #1\clist_if_empty:NF \l_ernie_marks_clist
      {\,\textcolor{Azure}{\ensuremath{^{\clist_use:Nn\l_ernie_marks_clist{,}}}}}
  }
\cs_new_protected:Npn \ernie_columns:n #1
  {
    \tl_clear:N \l_ernie_rows_tl
    \seq_map_indexed_inline:Nn \g_ernie_people_seq
      {
        \int_compare:nNnT {##1} > {1}
          {
            \int_compare:nNnTF {\int_mod:nn{##1-1}{#1}} = {0}
              {\tl_put_right:Nn \l_ernie_rows_tl {\\[.5pt]}}
              {\tl_put_right:Nn \l_ernie_rows_tl {&}}
          }
        \tl_put_right:Nn \l_ernie_rows_tl {##2}
      }
    \hbox_set:Nn \l_ernie_fit_box {
      \begin{tabular}{@{}l*{\int_eval:n{#1-1}}{@{\hspace{1.65em}}l}@{}}
        \tl_use:N \l_ernie_rows_tl
      \end{tabular}}
    \dim_compare:nNnTF {\box_wd:N\l_ernie_fit_box} > {\linewidth}
      {
        \int_compare:nNnTF {#1} > {1}
          {\exp_args:Nf \ernie_columns:n {\int_eval:n{#1-1}}}
          {\raggedright \seq_use:Nn \g_ernie_people_seq {\par}}
      }
      {\box_use:N \l_ernie_fit_box}
  }
\cs_new_protected:Npn \erniebyline
  {
    \seq_if_empty:NTF \g_ernie_people_seq
      {\def\and{\quad}\@author}
      {
        \int_set:Nn \l_tmpa_int {\seq_count:N \g_ernie_people_seq}
        \int_set:Nn \l_tmpb_int {\int_div_truncate:nn{\l_tmpa_int+3}{4}}
        \exp_args:Nf \ernie_columns:n
          {\int_div_truncate:nn{\l_tmpa_int+\l_tmpb_int-1}{\l_tmpb_int}}
      }
  }
\cs_new_protected:Npn \ernieinstitutions
  {
    \seq_if_empty:NF \g_ernie_affiliations_seq {
      \vspace{4pt}\raggedright
      \seq_map_indexed_inline:Nn \g_ernie_affiliations_seq {
        \int_compare:nNnT {##1} > {1} {\hskip 1.8em\relax}
        \int_compare:nNnT {\seq_count:N \g_ernie_affiliations_seq} > {1} {\inst{##1}}
        ##2}
      \par}
    \bool_if:NT \g_ernie_intern_bool {
      \vspace{1.5pt}\fontsize{9.5}{11.5}\selectfont
      \textcolor{Azure}{\ensuremath{^{\ddagger}}}\,\ernieinternnote\par}
  }
\cs_new_protected:Npn \erniecontacts
  {
    \seq_if_empty:NF \g_ernie_contacts_seq {
      \vspace{9pt}
      \sffamily\fontsize{9.6}{12.5}\selectfont\color{Slate}
      \hbox_set:Nn \l_ernie_fit_box {\seq_use:Nn\g_ernie_contacts_seq{\quad}}
      \dim_compare:nNnTF {\box_wd:N\l_ernie_fit_box} > {\linewidth}
        {\seq_use:Nn \g_ernie_contacts_seq {\par}}
        {\seq_use:Nn \g_ernie_contacts_seq {\hfill}}
      \par}
  }
\AtBeginDocument{
  \tl_if_empty:NF \g_ernie_names_tl {\cs_gset_eq:NN \@author \g_ernie_names_tl}
  \hypersetup{pdftitle={\@title},pdfauthor={\@author}}}
\ExplSyntaxOff

\def\ernie@split#1: #2\@nil{%
  \def\ernie@title{#1}\def\ernie@tail{#2}%
  \ifx\ernie@tail\@empty\let\ernie@subtitle\@empty
  \else\ernie@strip#2\@nil\fi}
\def\ernie@strip#1: \@nil{\def\ernie@subtitle{#1}}
\newsavebox{\erniewordmark}
\newsavebox{\erniepartnerbox}
% This repository ships no ERNIE logo. Put your own at logos/ernie.pdf (vector, preferred) or logos/ernie.png;
% without one a YOUR LOGO box stands in for the wordmark and the cover watermark is left out.
\newif\ifernie@haslogo
\def\ernie@logofile{}
\newcommand{\ernie@placeholderlogo}{%
  \tikz[baseline=-0.6ex]\node[draw=gray!70, rounded corners=2pt, inner xsep=6pt, inner ysep=4.2pt,
    font=\sffamily\bfseries\footnotesize, text=gray, minimum height=23.5pt]{YOUR LOGO};}
\newcommand{\ernie@findlogo}{%
  \IfFileExists{logos/ernie.pdf}{\ernie@haslogotrue\def\ernie@logofile{logos/ernie.pdf}}{%
  \IfFileExists{logos/ernie.png}{\ernie@haslogotrue\def\ernie@logofile{logos/ernie.png}}{%
  \IfFileExists{ernie.pdf}{\ernie@haslogotrue\def\ernie@logofile{ernie.pdf}}{%
  \IfFileExists{ernie.png}{\ernie@haslogotrue\def\ernie@logofile{ernie.png}}{}}}}}%
\AtBeginDocument{%
  \ernie@findlogo
  \expandafter\ernie@split\@title: \@nil
  \sbox{\erniewordmark}{\ifernie@haslogo
    \includegraphics[height=23.5pt,alt={ERNIE}]{\ernie@logofile}\else\ernie@placeholderlogo\fi}%
  \ifx\erniepartner\@empty\else
    \sbox{\erniepartnerbox}{\includegraphics[width=.43\textwidth,height=23.6pt,keepaspectratio,alt={Partner logo}]{\erniepartner}}%
  \fi}
% One title scale for papers and reports. A paper keeps the subtitle separator.
\newcommand{\ernie@titlepunct}{\ifernie@report\else\ifx\ernie@subtitle\@empty\else:\fi\fi}
\newcommand{\ernieheading}{%
  {\sffamily\bfseries\raggedright\color{Deep}%
    \fontsize{22}{26}\selectfont
    \setbox\@tempboxa=\hbox{\let\\\space\ernie@title\ernie@titlepunct}%
    \ifdim\wd\@tempboxa>2\linewidth \fontsize{19}{22.5}\selectfont
    \else\ifdim\wd\@tempboxa>\linewidth \fontsize{20}{23.5}\selectfont
    \fi\fi
    \ernie@title\ernie@titlepunct\par}%
  \ifx\ernie@subtitle\@empty\else
    \vspace{5pt}%
    {\sffamily\raggedright\fontsize{15.5}{19}\selectfont\color{Link}\ernie@subtitle\par}%
  \fi}
% Both layouts use the same running title. Select XCharter locally so that
% the body and mathematics keep the document's chosen font family.
\definecolor{ernieRunningInk}{HTML}{3F4B59}
\IfFileExists{T1XCharter-TLF.fd}
  {\newcommand{\ernie@headfont}{\fontfamily{XCharter-TLF}}}
  {\newcommand{\ernie@headfont}{\rmfamily}%
   \ClassInfo{ernie}{XCharter unavailable. Using the body font for running titles}}
\newcommand{\erniehead}{%
  \normalfont\ernie@headfont\fontsize{8.5}{10.5}\selectfont
  \color{ernieRunningInk}\frenchspacing\let\\\space
  \ifx\ernieshort\@empty
    \let\ernie@running\@title
    \setbox\@tempboxa=\hbox{\ernie@running}%
    \ifdim\wd\@tempboxa>\headwidth\let\ernie@running\ernie@title\fi
  \else\let\ernie@running\ernieshort\fi
  \setbox\@tempboxa=\hbox{\ernie@running}%
  \ifdim\wd\@tempboxa>\headwidth
    \raisebox{0pt}[9pt][2pt]{\parbox[b]{\headwidth}{\centering\fontsize{8}{9.4}\selectfont\ernie@running}}%
  \else\box\@tempboxa\fi}
\newcommand{\ernie@dot}{\hspace{.65em}\textcolor{Slate!72}{\textbullet}\hspace{.65em}}
\newcommand{\ernie@imprint}{%
  \sffamily\fontsize{8.8}{10.5}\selectfont\color{Slate}%
  \ifx\erniepublication\@empty
    \ernieorg
    \ifx\ernieorg\@empty\else\ifx\ernietype\@empty\else\ernie@dot\fi\fi
    \ernietype
  \else\erniepublication\fi}
\newcommand{\ernie@resources}{%
  \sffamily\fontsize{8.8}{10.5}\selectfont\color{Slate}%
  \def\ernie@sep{}%
  \def\ernie@field##1##2{\ifx##1\@empty\else\ernie@sep##2\let\ernie@sep\ernie@dot\fi}%
  \ernie@field\ernieproject{\href{\ernieproject}{\textcolor{Accent}{Project page}}}%
  \ernie@field\erniecode{\href{\erniecode}{\textcolor{Accent}{Code}}}%
  \ernie@field\ernieversion{\ernieversion}\ernie@field\erniedate{\erniedate}}
\newcommand{\folio}{\sffamily\fontsize{9.6}{11}\selectfont\color{Slate}\thepage}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[C]{\erniehead}
\renewcommand{\headrule}{%
  \vskip 1.8pt{\color{Hairline}\hrule height .4pt width\headwidth}\vskip-2.2pt}
\fancyfoot[C]{\folio}
\fancypagestyle{opening}{\fancyhf{}\renewcommand{\headrule}{}%
  \fancyfoot[L]{\ernie@imprint}%
  \fancyfoot[C]{\folio}\fancyfoot[R]{\ernie@resources}}

\newlength{\titleinset}
\setlength{\titleinset}{18pt}
\newcommand{\brandrule}{%
  \noindent\makebox[\linewidth][c]{%
    \textcolor{Vermilion}{\rule{\dimexpr\titleinset+\wd\erniewordmark\relax}{2pt}}%
    \textcolor{Cobalt}{\rule{\dimexpr\linewidth+\titleinset-\wd\erniewordmark\relax}{2pt}}}\par
  \nointerlineskip}
% Both front pages use the same inset, corner radius, background and top rule.
\tcbset{ernie title/.style={
  skin=standard,colback=Mist,colframe=Mist,arc=5pt,boxrule=0pt,
  boxsep=0pt,left=\titleinset,right=\titleinset,
  width=\dimexpr\linewidth+2\titleinset\relax,enlarge left by=-\titleinset,enlarge right by=-\titleinset,
  before={\par\thispagestyle{#1}\vspace*{\dimexpr-\headheight-\headsep-15pt\relax}\brandrule\noindent},
  before upper={\setlength{\parskip}{0pt}\setlength{\parindent}{0pt}}}}

% \ERNIEcoverbenchmarks[maximum]{model}{rows}{source note} is optional.
% Keep report data inert when a document switches to conference mode.
\newcommand{\ERNIEcoverbenchmarks}[4][100]{%
  \ifernie@report
    \ifdim#1pt>0pt
      \def\ernie@results{\def\ernie@maxscore{#1}\ernie@comparison{#2}{#3}{#4}}%
    \else
      \ClassError{ernie}{The benchmark axis maximum must be positive}{Choose a positive maximum.}%
    \fi
  \fi}
\ifernie@report
% Keep decorative artwork out of the reading order in tagged PDFs.
\newcommand{\ernie@decoration}[1]{%
  \ifdefined\SuspendTagging\SuspendTagging{ernie-art}\fi
  #1%
  \ifdefined\ResumeTagging\ResumeTagging{ernie-art}\fi}
% The supplied horizontal logo starts with the cube, followed by a clear gap.
% Clip in TeX to retain the original asset and its resolution.
\newcommand{\ernie@symbol}{%
  \ifernie@haslogo
  \begin{pgfpicture}
    \pgfpathrectangle{\pgfpointorigin}{\pgfpoint{.878\ht\erniewordmark}{\ht\erniewordmark}}
    \pgfusepath{clip}
    \pgftext[left,bottom]{\usebox{\erniewordmark}}%
  \end{pgfpicture}%
  \else\usebox{\erniewordmark}\fi}
\ExplSyntaxOn
\cs_new_protected:Npn \ernie@coverlogo
  {
    \str_case:VnF \ernie@reportlogo
      {
        {symbol}{\ernie@decoration{\ernie@symbol}}
        {full}{\usebox{\erniewordmark}}
      }
      {
        \exp_args:NnV \regex_match:nnTF { \A \s* ERNIE } \@title
          {\ernie@decoration{\ernie@symbol}}{\usebox{\erniewordmark}}
      }
  }
\ExplSyntaxOff
\newcommand{\ernie@covermeta}{%
  \sffamily\fontsize{10.5}{13}\selectfont\color{Slate}%
  \ifx\ernieversion\@empty\else\ernieversion
    \ifx\erniedate\@empty\else\ernie@dot\fi\fi\erniedate}
\newcommand{\ernie@coverhead}{%
  \noindent\makebox[\linewidth][l]{%
    \raisebox{-.5\height}{\resizebox{!}{24pt}{\ernie@coverlogo}}\hfill
    \ifx\erniepartner\@empty
      \raisebox{-.5\height}{\ernie@covermeta}%
    \else
      \raisebox{-.5\height}{\usebox{\erniepartnerbox}}%
    \fi}\par}
\renewcommand{\maketitle}{%
  \ernie@coverhead
  \vspace{24pt minus 13pt}%
  \ernieheading
  \vspace{11pt minus 4pt}%
  {\sffamily\bfseries\fontsize{12}{14.5}\selectfont\color{Deep}\noindent\erniebyline\par}%
  {\sffamily\fontsize{10.8}{13}\selectfont\color{Slate}\ernieinstitutions}%
  \ifx\erniepartner\@empty\else{\vspace{5pt}\ernie@covermeta\par}\fi}
\renewenvironment{abstract}{%
  \par\vspace{20pt minus 10pt}%
  {\sffamily\bfseries\fontsize{12}{14}\selectfont\color{Azure}Abstract\par}%
  \vspace{5pt}%
  \fontsize{11}{14.3}\selectfont\ignorespaces}
  {\par\nobreak\erniecontacts}
\newcommand{\ernie@covernotes}{%
   \par\begingroup
     \let\ernieversion\@empty\let\erniedate\@empty
     \sbox{\@tempboxa}{{\ernie@imprint}{\ernie@resources}}%
     \ifdim\wd\@tempboxa>0pt
       \nobreak\vspace{13pt}\noindent{\ernie@imprint}\hfill{\ernie@resources}\par
     \fi
   \endgroup}

% Paired bars and a numeric score, signed gap and rank for each benchmark.
% The shared axis starts at zero. Peers tied with the model share its rank.
\let\ernie@results\@empty
\newbox\ernie@resultbox
\newdimen\ernie@plotwidth
\newdimen\ernie@resultshrink
\newcommand{\ernie@key}[1]{\textcolor{#1}{\rule[1.5pt]{13pt}{4.5pt}}}
\newcommand{\ernie@comparison}[3]{%
  \global\ernie@resultshrink=11pt
  \ernie@plotwidth=.376\linewidth
  \sffamily\color{Deep}\parindent=0pt\parskip=0pt
  \fontsize{10}{12}\selectfont
  \noindent{\bfseries\fontsize{16.3}{19.5}\selectfont Benchmark results}\hfill
  \ernie@key{Accent}\enspace #1\qquad\ernie@key{ernie2}\enspace Best peer\par
  \vskip 14pt minus 5pt
  {\color{Slate}\ernie@sb\noindent
    \makebox[.242\linewidth][l]{Benchmark}%
    \makebox[\ernie@plotwidth][s]{%
      \makebox[0pt]{0}\hfill\makebox[0pt]{\fpeval{\ernie@maxscore/4}}\hfill
      \makebox[0pt]{\fpeval{\ernie@maxscore/2}}\hfill
      \makebox[0pt]{\fpeval{3*\ernie@maxscore/4}}\hfill\makebox[0pt]{\ernie@maxscore}}%
    \makebox[.142\linewidth][r]{Score}%
    \makebox[.13\linewidth][r]{Gap}%
    \makebox[.11\linewidth][r]{Rank}\par}
  \vskip 6pt{\color{Hairline}\hrule height .6pt}
  #2\par
  \vskip 6.5pt minus 3pt{\color{Hairline}\hrule height .6pt}\vskip 9pt minus 3pt
  {\color{Slate}\raggedright\fontsize{9.8}{12.5}\selectfont #3\par}}
\newcommand{\ernie@bar}[2]{%
  \makebox[\ernie@plotwidth][l]{%
    \rlap{\textcolor{Accent}{\rule[4.4pt]{\fpeval{#1/\ernie@maxscore}\ernie@plotwidth}{4.6pt}}}%
    \rlap{\textcolor{ernie2}{\rule[-1.4pt]{\fpeval{#2/\ernie@maxscore}\ernie@plotwidth}{4.6pt}}}}}
\newcommand{\ernie@benchlabel}[1]{%
  \fontsize{11.4}{13}\selectfont
  \sbox{\@tempboxa}{#1}%
  \ifdim\wd\@tempboxa>.223\linewidth
    \parbox[c]{.223\linewidth}{\raggedright\small #1}%
  \else\usebox{\@tempboxa}\fi}
\newcommand{\ernie@showgap}[1]{%
  \ifdim#1pt<0pt \ensuremath{-}\else\ifdim#1pt>0pt \ensuremath{+}\fi\fi
  \pgfmathprintnumber[fixed,precision=2,fixed zerofill,assume math mode=true]{\fpeval{abs(#1)}}}
\ExplSyntaxOn
\int_new:N \l_ernie_rank_int
\fp_new:N \l_ernie_best_fp
\NewDocumentCommand \ERNIEbenchmark { m m m }
  {
    \group_begin:
      \global\advance\ernie@resultshrink by 7pt
      \clist_if_empty:nT {#3}
        { \ClassError{ernie}{No~peer~scores~for~#1}{Supply~at~least~one~comparison~score.} }
      \fp_compare:nT { min(#2,#3) < 0 || max(#2,#3) > \ernie@maxscore }
        { \ClassError{ernie}{Score~outside~the~plot~range~for~#1}
            {Check~the~scores~and~the~optional~axis~maximum.} }
      \int_set:Nn \l_ernie_rank_int {1}
      \fp_zero:N \l_ernie_best_fp
      \clist_map_inline:nn {#3}
        {
          \fp_compare:nNnT {##1} > {#2} { \int_incr:N \l_ernie_rank_int }
          \fp_set:Nn \l_ernie_best_fp { max(\l_ernie_best_fp,##1) }
        }
      \vskip 7pt~minus~7pt\relax
      \noindent\rule[-6.5pt]{0pt}{20pt}
      \makebox[.242\linewidth][l]{\ernie@benchlabel{#1}}
      \ernie@decoration{\ernie@bar{#2}{\fp_use:N\l_ernie_best_fp}}
      \makebox[.142\linewidth][r]{\fontsize{12.4}{14}\selectfont\bfseries #2}
      \makebox[.13\linewidth][r]{
        \fontsize{11.5}{13}\selectfont\color{Slate}
        \ernie@showgap{\fp_eval:n{round(#2-\l_ernie_best_fp,2)}}}
      \makebox[.11\linewidth][r]{
        {\fontsize{12.4}{14}\selectfont\bfseries
         \int_compare:nNnT {\l_ernie_rank_int}={1}{\color{Azure}}
         \int_use:N\l_ernie_rank_int}
        \,{\color{Slate}/\,\int_eval:n{\clist_count:n{#3}+1}}}
      \par
    \group_end:
  }
\ExplSyntaxOff

% Reuse the original symbol at low opacity. Reserve a gap below the panel
% and scale the mark uniformly into the space left on this page.
\newcommand{\ernie@coverart}{%
  \iferniemotif\ifernie@haslogo
    \@tempdima=\dimexpr\pagegoal-\pagetotal-34pt\relax
    \ifdim\@tempdima>.36\textheight \@tempdima=.36\textheight\fi
    \ifdim\@tempdima>50pt
      \edef\ernie@markheight{\the\@tempdima}%
      \vfill\nointerlineskip
      \hbox to \linewidth{\hfil\ernie@decoration{%
        % A tagged image box carries a unique content ID. Do not copy it twice.
        \sbox{\erniewordmark}{\includegraphics[height=\ht\erniewordmark]{ernie}}%
        \begin{pgfpicture}
          \pgfsetfillopacity{.10}%
          \pgftext[left,bottom]{\resizebox{!}{\ernie@markheight}{\ernie@symbol}}%
        \end{pgfpicture}}\hskip-\titleinset}%
    \fi
  \fi\fi}

\tcbuselibrary{breakable}
\newbox\ernie@coverbody
% Allow 32pt for the panel and 28pt above the chart. Shrink the three
% title gaps first (13+4+10pt), then the row spacing. If still too tall,
% let the abstract break naturally and keep the chart together.
\newcommand{\ernie@fitcover}{%
  \@tempdima=\dimexpr\ht\ernie@coverbody+\dp\ernie@coverbody+32pt-\textheight\relax
  \ifvoid\ernie@resultbox
    \ernie@resultshrink=0pt
  \else
    \advance\@tempdima by \dimexpr\ht\ernie@resultbox+\dp\ernie@resultbox+28pt\relax
  \fi
  \ifdim\@tempdima>\dimexpr27pt+\ernie@resultshrink\relax \@tempdima=0pt\relax\fi
  \ifdim\@tempdima>27pt
    \global\setbox\ernie@resultbox=\vbox to
      \dimexpr\ht\ernie@resultbox-\@tempdima+27pt\relax{\unvbox\ernie@resultbox}%
    \@tempdima=27pt\relax
  \fi
  \ifdim\@tempdima>0pt
    \vbox to \dimexpr\ht\ernie@coverbody-\@tempdima\relax{\unvbox\ernie@coverbody}%
  \else\unvbox\ernie@coverbody\fi}
\newcommand{\ernie@finishcover}{%
  \par
  \ifvoid\ernie@resultbox\else
    \vskip 28pt\nointerlineskip
    \ifdim\ht\ernie@resultbox>\textheight
      \unvbox\ernie@resultbox
    \else\box\ernie@resultbox\fi
  \fi
  \ifnum\value{page}=1 \ernie@coverart\fi\clearpage}
\newenvironment{titlepanel}
  {\begin{tcolorbox}[ernie title=empty,breakable,top=20pt,bottom=20pt,
     after={\ernie@finishcover}]%
   \setbox\ernie@coverbody=\vbox\bgroup}
  {\par\ernie@covernotes\egroup
   % Build the chart only once, in reading order, before the panel group ends.
   \ifx\ernie@results\@empty\else
     \global\setbox\ernie@resultbox=\vbox{\begingroup\ernie@results\endgroup}%
   \fi
   \ernie@fitcover
   \end{tcolorbox}}
\else
\newcommand{\erniecorner}{%
  \iferniemotif
  \begin{pgfscope}
    \pgftransformshift{\pgfpoint{\tcb@width}{0pt}}
    \pgfpathrectangle{\pgfpoint{-168pt}{0pt}}{\pgfpoint{168pt}{162pt}}
    \pgfusepath{clip}
    \pgfsetroundjoin
    \pgfsetlinewidth{20pt}
    \pgfsetstrokecolor{Azure!3!Mist}
    \pgfpathmoveto{\pgfpoint{-123pt}{-20pt}}
    \pgfpathlineto{\pgfpoint{-123pt}{79.5pt}}
    \pgfpathlineto{\pgfpoint{-62pt}{114.5pt}}
    \pgfpathlineto{\pgfpoint{25pt}{64.5pt}}
    \pgfusepath{stroke}
    \pgfsetstrokecolor{Azure!3.6!Mist}
    \pgfpathmoveto{\pgfpoint{-70pt}{-12pt}}
    \pgfpathlineto{\pgfpoint{-70pt}{40.5pt}}
    \pgfpathlineto{\pgfpoint{14pt}{88.5pt}}
    \pgfusepath{stroke}
    \pgfsetfillcolor{Deep!4!Mist}
    \pgfpathcircle{\pgfpoint{-70pt}{40.5pt}}{10.4pt}
    \pgfusepath{fill}
  \end{pgfscope}
  \fi}
\newtcolorbox{titlepanel}{ernie title=opening,top=16pt,bottom=15pt,
  overlay={\erniecorner},after={\par}}
\renewcommand{\maketitle}{%
  \noindent\makebox[\linewidth][l]{%
    \raisebox{-.5\height}{\usebox{\erniewordmark}}%
    \ifx\erniepartner\@empty\else\hfill
      \raisebox{\dimexpr-.5\height+.9pt\relax}{\usebox{\erniepartnerbox}}\fi}\par
  \vspace{14.2pt}%
  \ernieheading
  \vspace{11pt}%
  {\sffamily\bfseries\fontsize{11.9}{14.5}\selectfont\color{black!88}\erniebyline\par}
  {\sffamily\fontsize{10.6}{13}\selectfont\color{Slate}\ernieinstitutions}}
\renewenvironment{abstract}{%
  \par\vspace{10pt}
  {\sffamily\bfseries\fontsize{11.8}{14}\selectfont\color{Azure}Abstract\par}
  \vspace{3.2pt}
  \fontsize{10.6}{13.2}\selectfont\ignorespaces}
  {\par\erniecontacts}
\fi
