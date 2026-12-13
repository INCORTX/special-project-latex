%% specialproject.cls — Special project / thesis-style report. Free to use for any course or institution. Edit freely.
%% Builds with XeLaTeX (latexmkrc in this folder selects it, on Overleaf too).
%%   \documentclass{specialproject}          English, Times (TeX Gyre Termes)
%%   \documentclass[thai]{specialproject}    Thai, TH Sarabun New from fonts/, Thai headings and labels
%%   any font: \reportfont{Name} (files in fonts/) or \setmainfont{Name} (installed fonts)
%%   text size: [10pt], [11pt], [12pt] (default), or any size with \fontsizeto{13pt} after \documentclass
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{specialproject}[2026/12/12 Special Project report]

\newif\if@sp@thai
\DeclareOption{thai}{\@sp@thaitrue}
\DeclareOption{xetex}{}   % accepted for older main.tex files; XeLaTeX is always used now
\newcommand{\sp@size}{12pt}
\DeclareOption{10pt}{\renewcommand{\sp@size}{10pt}}
\DeclareOption{11pt}{\renewcommand{\sp@size}{11pt}}
\DeclareOption{12pt}{\renewcommand{\sp@size}{12pt}}
\ProcessOptions\relax

\LoadClass[\sp@size,a4paper,oneside]{report}
% Any other body size, e.g. 13pt or 14pt: \fontsizeto{13pt} in the preamble. Headings, captions and
% footnotes scale with it (scrextend, from KOMA-Script, comes with TeX Live and Overleaf).
\newcommand{\fontsizeto}[1]{\RequirePackage{scrextend}\changefontsizes{#1}}
\@onlypreamble\fontsizeto
\RequirePackage{iftex}

% ---------- Page layout ----------
\RequirePackage[a4paper,left=1.5in,right=1in,top=1in,bottom=1in]{geometry}
% ---------- Fonts ----------
\ifXeTeX\else
  \ClassError{specialproject}{This template builds with XeLaTeX}%
    {Keep the file latexmkrc next to main.tex (Overleaf and latexmk read it), or choose
     Menu -> Compiler -> XeLaTeX on Overleaf, or run latexmk -xelatex main.tex}%
\fi
\RequirePackage{newtxmath}            % math stays Times-like
\RequirePackage[no-math]{fontspec}
% \reportfont[options]{Name}: the font in fonts/Name-Regular.ttf, -Bold, -Italic, -BoldItalic
\newcommand{\reportfont}[2][]{\setmainfont{#2}[Path=fonts/, Extension=.ttf, UprightFont=*-Regular,
  BoldFont=*-Bold, ItalicFont=*-Italic, BoldItalicFont=*-BoldItalic, #1]}
% Thai fallback in code (used by the thai option below). Defined outside \if...\fi: TeX would miscount
% the \if tokens inside these macros when it skips the block. No \begingroup: a Thai run can end at a
% closing brace, which would leave a group open.
\newif\ifsp@thaisw
\newcommand{\sp@thaiin}{\edef\@tempa{\f@family}\edef\@tempb{\ttdefault}%
  \ifx\@tempa\@tempb\sp@thaiswtrue\sp@thaicodefont\fi}
\newcommand{\sp@thaiout}{\ifsp@thaisw\sp@thaiswfalse\fontfamily{\ttdefault}\selectfont\fi}
\if@sp@thai
  \reportfont[Scale=1.4]{THSarabunNew}  % Scale: TH Sarabun New is small; 1.4 x 12pt ~ the usual 16-17pt Thai body size
  \XeTeXlinebreaklocale "th"            % break Thai lines between words
  \XeTeXlinebreakskip = 0pt plus 1pt
  % Thai inside code (lstlisting, \texttt, \verb): the code font has no Thai letters, so Thai characters
  % in typewriter text switch to TH Sarabun New and back (ucharclasses). Other text keeps its own font.
  \RequirePackage[Thai]{ucharclasses}
  \newfontfamily\sp@thaicodefont{THSarabunNew}[Path=fonts/, Extension=.ttf, UprightFont=*-Regular,
    BoldFont=*-Bold, ItalicFont=*-Italic, BoldItalicFont=*-BoldItalic, Scale=1.4]
  \setTransitionsFor{Thai}{\sp@thaiin}{\sp@thaiout}
\else
  \setmainfont{texgyretermes}[Extension=.otf, UprightFont=*-regular, BoldFont=*-bold,
    ItalicFont=*-italic, BoldItalicFont=*-bolditalic]   % TeX Gyre Termes = Times, found by file name (TeX Live, Overleaf)
\fi
% Thai text in any report (the Thai abstract of an English report): TH Sarabun New from fonts/, NFSS family spthai
\newfontfamily\sp@thaifont{THSarabunNew}[NFSSFamily=spthai, Ligatures=TeX, Path=fonts/, Extension=.ttf, UprightFont=*-Regular,
  BoldFont=*-Bold, ItalicFont=*-Italic, BoldItalicFont=*-BoldItalic, Scale=1.4]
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
\usetikzlibrary{positioning,arrows.meta,shapes.geometric}   % right=of, -{Stealth}, diamond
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
\if@sp@thai
  \renewcommand{\sp@advisorname}{อาจารย์ที่ปรึกษา}
  \renewcommand{\sp@reportname}{รายงานโครงงานพิเศษ}
  \renewcommand{\sp@submittedname}{รายงานโครงงานพิเศษนี้เป็นส่วนหนึ่งของการศึกษา\\ตามหลักสูตรรายวิชา}
  \renewcommand{\sp@yearname}{ปีการศึกษา}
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
  \crefname{algorithm}{อัลกอริทึมที่}{อัลกอริทึมที่} \Crefname{algorithm}{อัลกอริทึมที่}{อัลกอริทึมที่}
  \floatname{algorithm}{อัลกอริทึมที่}
  \AtBeginDocument{\renewcommand{\lstlistingname}{โค้ดที่}\renewcommand{\lstlistlistingname}{สารบัญโค้ด}}
  \crefname{listing}{โค้ดที่}{โค้ดที่} \Crefname{listing}{โค้ดที่}{โค้ดที่}
  \renewcommand{\listalgorithmname}{สารบัญอัลกอริทึม}
  \algrenewcommand{\algorithmicrequire}{\textbf{ข้อมูลเข้า:}}
  \algrenewcommand{\algorithmicensure}{\textbf{ผลลัพธ์:}}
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

% Abstracts in both languages, each with keywords, in either order:
%   \begin{abstracten}{keyword one, keyword two}  ...  \end{abstracten}     English
%   \begin{abstractth}{คำสำคัญหนึ่ง, คำสำคัญสอง}  ...  \end{abstractth}     Thai (TH Sarabun New in an English report too)
%   \begin{abstract}{...}                                                    the report's own language
% #1 heading, #2 contents entry, #3 "Keywords" word, #4 keywords
\newcommand{\sp@abstract}[4]{\chapter*{#1}\addcontentsline{toc}{chapter}{#2}%
  \def\sp@kwname{#3}\def\sp@kw{#4}}
\newcommand{\sp@endabstract}{\par\vspace{1em}\noindent\textbf{\sp@kwname:} \sp@kw}
\newenvironment{abstracten}[1]{\sp@abstract{Abstract}{Abstract}{Keywords}{#1}}{\sp@endabstract}
\if@sp@thai
  \newenvironment{abstractth}[1]{\sp@abstract{บทคัดย่อ}{บทคัดย่อ}{คำสำคัญ}{#1}}{\sp@endabstract}
  \renewenvironment{abstract}[1]{\begin{abstractth}{#1}}{\end{abstractth}}
\else
  \newenvironment{abstractth}[1]
    {\renewcommand{\rmdefault}{spthai}\normalfont
     \XeTeXlinebreaklocale "th"\XeTeXlinebreakskip = 0pt plus 1pt
     \sp@abstract{บทคัดย่อ}{\texorpdfstring{{\fontfamily{spthai}\selectfont บทคัดย่อ}}{บทคัดย่อ}}{คำสำคัญ}{#1}}
    {\sp@endabstract}
  \renewenvironment{abstract}[1]{\begin{abstracten}{#1}}{\end{abstracten}}
\fi

\endinput
