%% specialproject.cls — Special project / thesis-style report. Free to use for any course or institution. Edit freely.
%%   \documentclass{specialproject}          English, pdfLaTeX (Overleaf's default), Times
%%   \documentclass[thai]{specialproject}    Thai, XeLaTeX, TH Sarabun New from fonts/, Thai headings and labels
%%   \documentclass[xetex]{specialproject}   English, XeLaTeX, Times (TeX Gyre Termes); any font with \reportfont or \setmainfont
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{specialproject}[2026/12/12 Special Project report]

\newif\if@sp@thai
\newif\if@sp@xe
\DeclareOption{thai}{\@sp@thaitrue\@sp@xetrue}
\DeclareOption{xetex}{\@sp@xetrue}
\ProcessOptions\relax

\LoadClass[12pt,a4paper,oneside]{report}
\RequirePackage{iftex}

% ---------- Page layout ----------
\RequirePackage[a4paper,left=1.5in,right=1in,top=1in,bottom=1in]{geometry}
% ---------- Fonts ----------
\if@sp@xe
  \ifXeTeX\else
    \ClassError{specialproject}{The thai and xetex options need XeLaTeX}%
      {Overleaf: Menu -> Compiler -> XeLaTeX. Locally: latexmk -xelatex main.tex}%
  \fi
  \RequirePackage{newtxmath}            % math stays Times-like
  \RequirePackage[no-math]{fontspec}
  % \reportfont[options]{Name}: the font in fonts/Name-Regular.ttf, -Bold, -Italic, -BoldItalic
  \newcommand{\reportfont}[2][]{\setmainfont{#2}[Path=fonts/, Extension=.ttf, UprightFont=*-Regular,
    BoldFont=*-Bold, ItalicFont=*-Italic, BoldItalicFont=*-BoldItalic, #1]}
  \if@sp@thai
    \reportfont[Scale=1.4]{THSarabunNew}  % Scale: TH Sarabun New is small; 1.4 x 12pt ~ the usual 16-17pt Thai body size
    \XeTeXlinebreaklocale "th"            % break Thai lines between words
    \XeTeXlinebreakskip = 0pt plus 1pt
  \else
    \setmainfont{texgyretermes}[Extension=.otf, UprightFont=*-regular, BoldFont=*-bold,
      ItalicFont=*-italic, BoldItalicFont=*-bolditalic]   % TeX Gyre Termes = Times, found by file name (TeX Live, Overleaf)
  \fi
\else
  \RequirePackage[T1]{fontenc}
  \RequirePackage[utf8]{inputenc}
  \RequirePackage{newtxtext,newtxmath}   % Times-like text and math
  \newcommand{\reportfont}[2][]{\ClassError{specialproject}{\string\reportfont\space needs XeLaTeX}%
    {Use \string\documentclass[xetex]{specialproject} or [thai] and compile with XeLaTeX.}}
\fi
\RequirePackage{setspace}
\onehalfspacing
\setlength{\parindent}{0.5in}
\RequirePackage{indentfirst}

% ---------- Common packages ----------
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{amsmath}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\RequirePackage{pgfgantt}
\RequirePackage{subcaption}          % sub-figures (a), (b)
\RequirePackage{multirow}            % cells spanning rows
\RequirePackage{siunitx}             % numbers and units: \SI{3.5}{\milli\second}
\RequirePackage{listings}            % code listings
\lstset{basicstyle=\ttfamily\small, breaklines=true, frame=single,
  numbers=left, numberstyle=\tiny, columns=fullflexible, keepspaces=true}
\RequirePackage{algorithm}           % algorithm float
\RequirePackage{algpseudocode}       % pseudocode
\RequirePackage{url}
\RequirePackage{caption}
\captionsetup{font=small,labelfont=bf}
\RequirePackage[numbers,square,sort&compress]{natbib}
\RequirePackage[hidelinks]{hyperref}
\hypersetup{pdfcreator={LaTeX with the INCORTX special project template}}   % PDF properties; change it with \hypersetup
\RequirePackage[nameinlink,capitalise]{cleveref}

% ---------- Words the class prints (English; Thai with the thai option) ----------
\newcommand{\sp@advisorname}{Advisor}
\newcommand{\sp@reportname}{A Special Project Report}
\newcommand{\sp@submittedname}{A Special Project Report Submitted in Partial Fulfillment of\\
  the Requirements for the Course}
\newcommand{\sp@yearname}{Academic Year}
\newcommand{\sp@abstractname}{Abstract}
\newcommand{\sp@keywordsname}{Keywords}
\if@sp@thai
  \renewcommand{\sp@advisorname}{อาจารย์ที่ปรึกษา}
  \renewcommand{\sp@reportname}{รายงานโครงงานพิเศษ}
  \renewcommand{\sp@submittedname}{รายงานโครงงานพิเศษนี้เป็นส่วนหนึ่งของการศึกษา\\ตามหลักสูตรรายวิชา}
  \renewcommand{\sp@yearname}{ปีการศึกษา}
  \renewcommand{\sp@abstractname}{บทคัดย่อ}
  \renewcommand{\sp@keywordsname}{คำสำคัญ}
  \renewcommand{\contentsname}{สารบัญ}
  \renewcommand{\listfigurename}{สารบัญรูป}
  \renewcommand{\listtablename}{สารบัญตาราง}
  \renewcommand{\bibname}{บรรณานุกรม}
  \renewcommand{\chaptername}{บทที่}
  \renewcommand{\appendixname}{ภาคผนวก}
  \renewcommand{\figurename}{รูปที่}
  \renewcommand{\tablename}{ตารางที่}
  \crefname{chapter}{บทที่}{บทที่}           \Crefname{chapter}{บทที่}{บทที่}
  \crefname{section}{หัวข้อ}{หัวข้อ}           \Crefname{section}{หัวข้อ}{หัวข้อ}
  \crefname{subsection}{หัวข้อ}{หัวข้อ}        \Crefname{subsection}{หัวข้อ}{หัวข้อ}
  \crefname{figure}{รูปที่}{รูปที่}             \Crefname{figure}{รูปที่}{รูปที่}
  \crefname{table}{ตารางที่}{ตารางที่}         \Crefname{table}{ตารางที่}{ตารางที่}
  \crefname{equation}{สมการ}{สมการ}         \Crefname{equation}{สมการ}{สมการ}
  \crefname{appendix}{ภาคผนวก}{ภาคผนวก}     \Crefname{appendix}{ภาคผนวก}{ภาคผนวก}
  \crefname{algorithm}{อัลกอริทึม}{อัลกอริทึม} \Crefname{algorithm}{อัลกอริทึม}{อัลกอริทึม}
\fi

% ---------- Chapter headings: compact, centred ----------
\RequirePackage{titlesec}
\titleformat{\chapter}[display]
  {\normalfont\bfseries\centering}{\Large\MakeUppercase{\chaptertitlename}\ \thechapter}{0.5em}{\Large\MakeUppercase}
\titlespacing*{\chapter}{0pt}{0pt}{2em}
\titleformat{\section}{\normalfont\large\bfseries}{\thesection}{1em}{}
\titleformat{\subsection}{\normalfont\normalsize\bfseries}{\thesubsection}{1em}{}

% ---------- Page numbers at top right ----------
\RequirePackage{fancyhdr}
\fancypagestyle{plain}{\fancyhf{}\fancyhead[R]{\thepage}\renewcommand{\headrulewidth}{0pt}}
\pagestyle{plain}

% ---------- Project information ----------
\newcommand{\@projecttitle}{Project Title}
\newcommand{\projecttitle}[1]{\renewcommand{\@projecttitle}{#1}}
\newcommand{\@advisor}{Advisor Name}
\newcommand{\advisor}[1]{\renewcommand{\@advisor}{#1}}
\newcommand{\@program}{}   % optional; leave empty to omit
\newcommand{\program}[1]{\renewcommand{\@program}{#1}}
\newcommand{\@faculty}{Faculty Name}
\newcommand{\faculty}[1]{\renewcommand{\@faculty}{#1}}
\newcommand{\@university}{University Name}
\newcommand{\university}[1]{\renewcommand{\@university}{#1}}
\newcommand{\@course}{}   % optional; leave empty to omit the course line
\newcommand{\course}[1]{\renewcommand{\@course}{#1}}
% Cover statement: the line(s) above the faculty. Set your own with \statement{...} (use \\ for a line break).
% Not set: "A Special Project Report", plus "Submitted in Partial Fulfillment ... the Course <\course>" when \course is set.
\newcommand{\@statement}{}
\newcommand{\statement}[1]{\renewcommand{\@statement}{#1}}
\newcommand{\@academicyear}{2026}
\newcommand{\academicyear}[1]{\renewcommand{\@academicyear}{#1}}

% Authors: call \addauthor{Name Surname}{Student ID} once per author (one or more)
\newcommand{\@authorlist}{}
\newcommand{\addauthor}[2]{%
  \g@addto@macro\@authorlist{#1 & #2 \\}}

% ---------- Cover page ----------
\renewcommand{\maketitle}{%
  \begin{titlepage}
    \centering
    \vspace*{0.4in}
    {\Large\bfseries\MakeUppercase{\@projecttitle}\par}
    \vfill
    {\large\begin{tabular}{l l}\@authorlist\end{tabular}\par}
    \vfill
    {\large \sp@advisorname: \@advisor\par}
    \vfill
    \if\relax\detokenize\expandafter{\@statement}\relax
      \if\relax\detokenize\expandafter{\@course}\relax
        \sp@reportname\\
      \else
        \sp@submittedname\ \@course\\
      \fi
    \else
      \@statement\\
    \fi
    \if\relax\detokenize\expandafter{\@program}\relax\else\@program\\\fi
    \@faculty\\
    \@university\\
    \sp@yearname\ \@academicyear
    \vspace*{0.5in}
  \end{titlepage}}

% ---------- Front matter / main matter ----------
\newcommand{\frontmatter}{\clearpage\pagenumbering{roman}}
\newcommand{\mainmatter}{\clearpage\pagenumbering{arabic}}

% Abstract with keywords
\renewenvironment{abstract}[1]
  {\chapter*{\sp@abstractname}\addcontentsline{toc}{chapter}{\sp@abstractname}%
   \newcommand{\@keywords}{#1}}
  {\par\vspace{1em}\noindent\textbf{\sp@keywordsname:} \@keywords}

\endinput
