%% specialproject.cls — Special project / thesis-style report (English). Free to use for any course or institution.
%% Compiles with pdfLaTeX (Overleaf default). Edit freely.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{specialproject}[2026/12/09 Special Project report]

\LoadClass[12pt,a4paper,oneside]{report}

% ---------- Page layout ----------
\RequirePackage[a4paper,left=1.5in,right=1in,top=1in,bottom=1in]{geometry}
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{newtxtext,newtxmath}   % Times-like text and math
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
    {\large Advisor: \@advisor\par}
    \vfill
    \if\relax\detokenize\expandafter{\@statement}\relax
      \if\relax\detokenize\expandafter{\@course}\relax
        A Special Project Report\\
      \else
        A Special Project Report Submitted in Partial Fulfillment of\\
        the Requirements for the Course \@course\\
      \fi
    \else
      \@statement\\
    \fi
    \if\relax\detokenize\expandafter{\@program}\relax\else\@program\\\fi
    \@faculty\\
    \@university\\
    Academic Year \@academicyear
    \vspace*{0.5in}
  \end{titlepage}}

% ---------- Front matter / main matter ----------
\newcommand{\frontmatter}{\clearpage\pagenumbering{roman}}
\newcommand{\mainmatter}{\clearpage\pagenumbering{arabic}}

% Abstract with keywords
\renewenvironment{abstract}[1]
  {\chapter*{Abstract}\addcontentsline{toc}{chapter}{Abstract}%
   \newcommand{\@keywords}{#1}}
  {\par\vspace{1em}\noindent\textbf{Keywords:} \@keywords}

\endinput
