\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ernie}[2026/12/15 v2.0 ERNIE technical reports and research papers]
% Types:   report (default): cover page, contents page, back-references in the bibliography.
%          conference: research papers and arXiv versions of conference papers; the text starts on page 1.
% Options: times (default) or pagella body text; toc / notoc and backrefs / nobackrefs override the type;
%          noalgorithm leaves the algorithm float to another package.
% Colours, table marks, plot styles and contributor lists are in ernie-kit.sty, which also works inside
% conference templates.
% The ERNIE wordmark is not included: put your own logo at logos/ernie.pdf (or .png); without one a
% YOUR LOGO placeholder is shown.
\newif\ifernie@report
\ernie@reporttrue
\DeclareOption{report}{\ernie@reporttrue}
% (not "paper": geometry would read a global option of that name as its paper key)
\DeclareOption{conference}{\ernie@reportfalse}
\def\ernie@font{times}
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
\ifx\ernie@font\ernie@times
  \RequirePackage{newtxtext}
\else
  \RequirePackage{newpxtext}
\fi
\IfFileExists{sourcesans.sty}
  {\RequirePackage[scaled=1.01]{sourcesans}}
  {\RequirePackage[scaled=1.01]{sourcesanspro}}
% amsthm has to come before newtxmath and newpxmath, which also define \openbox
\RequirePackage{amsmath,amsthm}
\ifx\ernie@font\ernie@times
  \RequirePackage{newtxmath}
\else
  \RequirePackage{newpxmath}
\fi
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
\hypersetup{pdfencoding=auto,psdextra,colorlinks,linkcolor=Reference,citecolor=Reference,urlcolor=Azure,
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
\newcommand{\ernieshort}{}
\newcommand{\ernieproject}{}
\newcommand{\erniecode}{}
\newcommand{\ernieinternnote}{Work done during an internship at Baidu.}
\pgfkeys{/ernie/.is family,/ernie,
  partner-logo/.store in=\erniepartner, running-title/.store in=\ernieshort,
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
\renewcommand{\bibfont}{\fontsize{9.9}{12.5}\selectfont}
\renewcommand{\bibsection}{\section*{References}\pdfbookmark[1]{References}{refs}}

\ifx\ernie@font\ernie@times\linespread{1.035}\else\linespread{1.05}\fi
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

% Headings use the kernel's \@startsection (works with tagged PDF); numbers hang in the left margin
\renewcommand\section{\@startsection{section}{1}{\z@}{12pt plus 3pt minus 2pt}{3pt}%
  {\sffamily\bfseries\fontsize{16.3}{19.4}\selectfont\color{Deep}}}
\renewcommand\subsection{\@startsection{subsection}{2}{\z@}{8pt plus 2pt minus 1pt}{1.5pt}%
  {\sffamily\bfseries\fontsize{12.7}{15.4}\selectfont\color{Deep}}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}{7pt plus 2pt}{.1pt}%
  {\sffamily\bfseries\fontsize{11.5}{13.5}\selectfont\color{Deep}}}
\renewcommand\paragraph{\@startsection{paragraph}{4}{\z@}{2pt plus 1pt}{-.55em}{\normalfont\bfseries\color{Deep}}}
\renewcommand\@seccntformat[1]{%
  \ifcsname ernie@num@#1\endcsname\csname ernie@num@#1\endcsname\else\csname the#1\endcsname\quad\fi}
\def\ernie@num@section{\llap{\textcolor{Accent}{\thesection}\hspace{.64em}}}
\def\ernie@num@subsection{\llap{\textcolor{Accent}{\thesubsection}\hspace{.66em}}}
\def\ernie@num@subsubsection{\llap{\thesubsubsection\hspace{.5em}}}

% Contents page (type report, or option toc): set right after the title panel, on its own page
\setcounter{tocdepth}{2}
\renewcommand\numberline[1]{\hb@xt@\@tempdima{\textcolor{Accent}{#1}\hfil}}
\newcommand\ernie@tocline[6]{% indent, number width, before space, font, title, page
  \addvspace{#3}%
  {\leftskip#1\relax\rightskip\@tocrmarg\parfillskip-\rightskip\parindent#1\relax
   \interlinepenalty\@M\leavevmode\@tempdima#2\relax\advance\leftskip\@tempdima\null\nobreak\hskip-\leftskip
   {#4#5}\nobreak\hfill\nobreak\hb@xt@\@pnumwidth{\hfil#4\mdseries\color{Slate}#6}\par}}
\renewcommand*\l@section[2]{\ifnum\c@tocdepth>\z@\addpenalty\@secpenalty
  \ernie@tocline{0pt}{2.1em}{7pt plus 2pt}{\sffamily\bfseries\fontsize{11}{14}\selectfont\color{Deep}}{#1}{#2}\fi}
\renewcommand*\l@subsection[2]{\ifnum\c@tocdepth>\@ne
  \ernie@tocline{2.1em}{2.6em}{1.5pt}{\fontsize{10.4}{13.2}\selectfont\color{black!86}}{#1}{#2}\fi}
\newcommand\ernie@tocappendix{\par\addvspace{13pt plus 2pt}%
  {\sffamily\bfseries\fontsize{8.8}{11}\selectfont\color{Slate}APPENDIX\par}\vskip 1pt}
\g@addto@macro\appendix{\addtocontents{toc}{\protect\ernie@tocappendix}}
\newcommand\ernie@contents{\pdfbookmark[1]{\contentsname}{ernie-contents}\tableofcontents}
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
  {\fontsize{10.45}{13.2}\selectfont\begin{list}{\textcolor{Accent}{\ding{\numexpr171+\value{enumi}\relax}}}{%
    \usecounter{enumi}\setlength{\leftmargin}{1.40em}\setlength{\labelwidth}{1em}%
    \setlength{\labelsep}{.40em}\setlength{\itemsep}{2pt}\setlength{\parsep}{0pt}%
    \setlength{\topsep}{1pt}\setlength{\partopsep}{0pt}}}
  {\end{list}}


\newcommand{\appentry}[2]{%
  \hyperref[#1]{\makebox[\linewidth][l]{%
    \makebox[2.48em][l]{\textcolor{Accent}{\bfseries\ref*{#1}}}%
    \textcolor{Deep}{#2}\hfill\textcolor{Slate}{\pageref*{#1}}}}}
\newenvironment{appendixguide}
  {\par\begingroup\sffamily\fontsize{9}{11.2}\selectfont
   \setlength{\tabcolsep}{0pt}\renewcommand{\arraystretch}{1.14}%
   \arrayrulecolor{Hairline}\noindent
   \begin{tabular*}{\linewidth}{@{\extracolsep{\fill}}p{.309\linewidth}p{.309\linewidth}p{.309\linewidth}@{}}
   \toprule[.55pt]}
  {\bottomrule[.55pt]\end{tabular*}\par\arrayrulecolor{Deep!67}\endgroup}

\newcommand{\fs@erniealgorithm}{%
  \fs@ruled
  \def\@fs@pre{{\color{Slate!80}\hrule height .55pt}\kern 3.5pt}%
  \def\@fs@mid{\kern 3pt{\color{Hairline}\hrule height .42pt}\kern 3pt}%
  \def\@fs@post{\kern 3pt{\color{Slate!80}\hrule height .55pt}}}
% The algorithm float is set up at \begin{document}, so packages loaded after ernie are seen:
% algorithm2e keeps its own environment, algorithm.sty gets the ERNIE rules.
\AtBeginDocument{%
  \ifernie@algorithm\@ifpackageloaded{algorithm2e}{}{%
    \@ifundefined{algorithm}
      {\floatstyle{erniealgorithm}\newfloat{algorithm}{tbp}{loa}\floatname{algorithm}{Algorithm}}
      {\@ifpackageloaded{algorithm}{\floatstyle{erniealgorithm}\restylefloat{algorithm}}{}}%
    \floatstyle{plain}%
    \captionsetup[algorithm]{position=top,font=detail,labelfont=brand,labelsep=quad}%
    \providecommand*{\algorithmautorefname}{Algorithm}}\fi}
\DeclareCaptionFont{detail}{\fontsize{9.7}{12.2}\selectfont}
\DeclareCaptionFont{brand}{\sffamily\bfseries\color{Accent}}
\captionsetup{font=detail,labelfont=brand,labelsep=quad,skip=6pt,singlelinecheck=false}
\captionsetup[table]{position=top}
\captionsetup[figure]{position=bottom}
\renewcommand{\arraystretch}{1.12}
\arrayrulecolor{Deep!67}
\setlength{\heavyrulewidth}{.8pt}
\setlength{\lightrulewidth}{.42pt}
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
% Wordmark: your logo file logos/ernie.pdf (or logos/ernie.png; a vector PDF wins over the PNG), else a placeholder
\newcommand{\ernie@placeholderlogo}{%
  \tikz[baseline=-0.6ex]\node[draw=gray!70, rounded corners=2pt, inner xsep=6pt, inner ysep=4.2pt,
    font=\sffamily\bfseries\footnotesize, text=gray, minimum height=23.5pt]{YOUR LOGO};}
\newcommand{\ernie@wordmark}{%
  \IfFileExists{logos/ernie.pdf}{\includegraphics[height=23.5pt,alt={ERNIE}]{logos/ernie.pdf}}{%
  \IfFileExists{logos/ernie.png}{\includegraphics[height=23.5pt,alt={ERNIE}]{logos/ernie.png}}{%
  \IfFileExists{ernie.pdf}{\includegraphics[height=23.5pt,alt={ERNIE}]{ernie.pdf}}{%
  \IfFileExists{ernie.png}{\includegraphics[height=23.5pt,alt={ERNIE}]{ernie.png}}{%
  \ernie@placeholderlogo}}}}}%
\AtBeginDocument{%
  \expandafter\ernie@split\@title: \@nil
  \sbox{\erniewordmark}{\ernie@wordmark}%
  \ifx\erniepartner\@empty\else
    \sbox{\erniepartnerbox}{\includegraphics[width=.43\textwidth,height=23.6pt,keepaspectratio,alt={Partner logo}]{\erniepartner}}%
  \fi}
\newcommand{\ernieheading}{%
  {\sffamily\bfseries\color{Deep}\raggedright\fontsize{26}{28}\selectfont
   \setbox\@tempboxa=\hbox{\let\\\space\ernie@title\ifx\ernie@subtitle\@empty\else:\fi}%
   \ifdim\wd\@tempboxa>1.85\linewidth\fontsize{22}{24.5}\selectfont
   \else\ifdim\wd\@tempboxa>\linewidth\fontsize{24}{26.5}\selectfont\fi\fi
   \ernie@title\ifx\ernie@subtitle\@empty\else:\fi\par}%
  \ifx\ernie@subtitle\@empty\else
    \vspace{1.8pt}%
    {\sffamily\raggedright\fontsize{18.3}{21.3}\selectfont\color{Link}\ernie@subtitle\par}%
  \fi}
\newcommand{\erniehead}{%
  \normalfont\fontsize{9.4}{11}\selectfont\color{Slate}\let\\\space
  \ifx\ernieshort\@empty
    \let\ernie@running\@title
    \setbox\@tempboxa=\hbox{\ernie@running}%
    \ifdim\wd\@tempboxa>\headwidth\let\ernie@running\ernie@title\fi
  \else\let\ernie@running\ernieshort\fi
  \setbox\@tempboxa=\hbox{\ernie@running}%
  \ifdim\wd\@tempboxa>\headwidth
    \raisebox{0pt}[9pt][2pt]{\parbox[b]{\headwidth}{\centering\fontsize{8.6}{9.7}\selectfont\ernie@running}}%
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
\renewcommand{\headrule}{\vskip 5pt{\color{Hairline}\hrule height .38pt width\headwidth}\vskip-5.38pt}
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
\newtcolorbox{titlepanel}{skin=standard,colback=Mist,colframe=Mist,arc=5pt,boxrule=0pt,
  boxsep=0pt,left=\titleinset,right=\titleinset,top=16pt,bottom=15pt,
  width=\dimexpr\linewidth+2\titleinset\relax,enlarge left by=-\titleinset,enlarge right by=-\titleinset,
  before={\par\thispagestyle{opening}\vspace*{\dimexpr-\headheight-\headsep-15pt\relax}\brandrule\noindent},after={\par},
  overlay={\erniecorner},before upper={\setlength{\parskip}{0pt}\setlength{\parindent}{0pt}}}
\renewcommand{\maketitle}{%
  \noindent\makebox[\linewidth][l]{%
    \raisebox{-.5\height}{\usebox{\erniewordmark}}%
    \ifx\erniepartner\@empty\else\hfill
      \raisebox{\dimexpr-.5\height+.9pt\relax}{\usebox{\erniepartnerbox}}\fi}\par
  \vspace{13.5pt}%
  \ernieheading
  \vspace{9pt}%
  {\sffamily\bfseries\fontsize{11.9}{14.5}\selectfont\color{black!88}\erniebyline\par}
  {\sffamily\fontsize{10.6}{13}\selectfont\color{Slate}\ernieinstitutions}}
\renewenvironment{abstract}{%
  \par\vspace{10pt}
  {\sffamily\bfseries\fontsize{11.8}{14}\selectfont\color{Azure}Abstract\par}
  \vspace{3.2pt}
  \fontsize{10.6}{13.2}\selectfont\ignorespaces}
  {\par\erniecontacts}
