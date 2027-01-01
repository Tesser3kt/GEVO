%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% The Legrand Orange Book
% LaTeX Class
% Version 3.1 (February 18, 2022)
%
% Authors:
% Vel (vel@latextemplates.com)
% Mathias Legrand (legrand.mathias@gmail.com)
%
% This class originates from:
% https://www.LaTeXTemplates.com
%
% License:
% CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%----------------------------------------------------------------------------------------
%  CLASS CONFIGURATION
%----------------------------------------------------------------------------------------

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{LegrandOrangeBook}[2022/01/26 The Legrand Orange Book Class v3.0]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}} % Pass
% through any options to the base class
\ProcessOptions\relax % Process given options

\LoadClass{book} % Load the base class

%----------------------------------------------------------------------------------------
%   REQUIRED PACKAGES AND CONFIGURATIONS
%----------------------------------------------------------------------------------------

\usepackage{graphicx} % Required for including pictures
\graphicspath{{figs/}} % Specifies the directory where pictures are stored

\usepackage{float} % Allows more precisely positioning floats e.g.
% \begin{figure}[H]

\usepackage{subcaption} % subfigures

\usepackage[svgnames, table]{xcolor} % Required for
% defining and using custom colors

\usepackage{calc} % For simpler calculations - used for spacing the
% index letter headings correctly

\usepackage{changepage} % Required for temporarily indenting text blocks

\usepackage[toc]{appendix} % Required for the appendices chapters

\usepackage{etoolbox} % Required for conditional logic and easily
% changing commands

%----------------------------------------------------------------------------------------
%  MARGINS
%----------------------------------------------------------------------------------------

\usepackage{geometry} % Required for adjusting page dimensions and margins

\geometry{
  top=3cm, % Top margin
  bottom=2.5cm, % Bottom margin
  inner=3cm, % Inner margin (left on odd pages, right on even or left
  % in oneside mode)
  outer=3cm, % Outer margin (right on odd pages, left on even or
  % right in oneside mode)
  headsep=10pt, % Space from the top margin to the baseline of the header
  headheight=0.5cm, % Header height
  footskip=1.4cm, % Space from the bottom margin to the baseline of the footer
  columnsep=1cm, % Horizontal space between columns when in two column mode
  %showframe, % Uncomment to show how the type block is set on the page
}

%----------------------------------------------------------------------------------------
%  LANGUAGE
%----------------------------------------------------------------------------------------

\usepackage[greek, english, czech]{babel}
\usepackage{csquotes}

%----------------------------------------------------------------------------------------
%  FONTS
%----------------------------------------------------------------------------------------

\usepackage[LGR, T1]{fontenc}
\usepackage{tgadventor} % Avantgarde clone for headings (real ť/ď
% glyphs, unlike avant's fake t+')

\usepackage{mathptmx} % Use the Adobe Times Roman as the default text
% font together with math symbols from the Sym­bol, Chancery and
% Com­puter Modern fonts
\usepackage{tgtermes} % Times clone for text: psnfss ptm builds ť/ď
% as t+' with too-wide metrics

\usepackage{microtype} % Improve typography
% Better line spacing.
\renewcommand{\baselinestretch}{1.1}

%----------------------------------------------------------------------------------------
%  HEADERS AND FOOTERS
%----------------------------------------------------------------------------------------

\usepackage{fancyhdr} % Required for customizing headers and footers
\pagestyle{fancy} % Enable the custom headers and footers

\renewcommand{\headrulewidth}{0.5pt} % Top horizontal rule thickness

\renewcommand{\chaptermark}[1]{\markboth{\sffamily\normalsize\bfseries\chaptername\ \thechapter.~#1}{}}
% Redefine the styling of the current chapter name in the header
\renewcommand{\sectionmark}[1]{\markright{\sffamily\normalsize\thesection~#1}{}}
% Redefine the styling of the current section name in the header

\fancyhf{} % Clear default headers and footers

\fancyhead[LE, RO]{\sffamily\thepage} % Header for left even pages
% and right odd pages

\fancyhead[LO]{\rightmark} % Header for left odd pages

\fancyhead[RE]{\leftmark} % Header for right even pages

\fancypagestyle{plain}{ % Style for when a plain pagestyle is specified
  \fancyhead{} % Clear headers
  \renewcommand{\headrulewidth}{0pt} % Remove header rule
}

\usepackage{emptypage} % This package removes headers and footers on
% empty pages between chapters

%----------------------------------------------------------------------------------------
%  SECTION STYLING
%----------------------------------------------------------------------------------------

\setcounter{secnumdepth}{3} % Number sections down to subsubsections,
% a value of 2 will number to subsections only and 1 to sections only

\usepackage[
  explicit, % Specify section names explicitly in \titleformat with #1
  newparttoc, % Required for writing the part toc entry number in a
  % standard way (overriding default LaTeX behavior) so the titletoc
  % package can style it
]{titlesec} % Required for modifying sections

%-------------------------------------------

% Command to create and output the parts pages
\newcommand{\outputpartpage}[2]{
  \begin{tikzpicture}[remember picture, overlay]
    \node[anchor=center, rectangle, fill=DarkCyan!20, inner sep=0pt,
    minimum height=\paperheight, minimum width=\paperwidth] at
    (current page.center) {}; % Background color
    \node[anchor=north west, inner sep=0pt, xshift=\Gm@lmargin,
    yshift=-\Gm@tmargin] at (current page.north west)
    {\fontsize{220pt}{220pt}\selectfont\sffamily\bfseries\textcolor{DarkCyan!40}{#1}};
    % Part number
    \node[anchor=north east, inner sep=0pt, xshift=-\Gm@rmargin,
    yshift=-\Gm@tmargin] at (current page.north east)
    {\fontsize{30pt}{30pt}\selectfont\sffamily\bfseries\textcolor{DarkCyan}{\strut
    #2}}; % Part title
    \node[anchor=south east, inner sep=0pt, xshift=-\Gm@rmargin,
    yshift=\Gm@bmargin] at (current page.south east) { % Mini table of contents
      \parbox[t][][t]{8.5cm}{ % Width of box holding the mini ToC
        \begingroup\setcounter{tocdepth}{2}\printcontents[part]{l}{0}{}\endgroup
        %
        % Display the mini table of contents showing chapters and
        % sections, change tocdepth to 2 to also show subsections or
        % 0 to only show chapters
      }
    };
  \end{tikzpicture}
}

\titleformat
{\part} % Section type being modified
[block] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\startcontents[part]\outputpartpage{\thepart}{#1}} % Format of the
% whole section
{} % Format of the section label
{0em} % Space between the title and label
{} % Code before the label
[] % Code after the label

%-------------------------------------------

% Command to store the current chapter image to use for all future
% chapters, can be changed any time in the document and can be empty
\newcommand{\thechapterimage}{}
\newcommand{\chapterimage}[1]{\renewcommand{\thechapterimage}{#1}}

% Command to store the current whitespace above the chapter title box
% for all future chapters, can be changed at any time in the document
\newcommand{\thechapterspaceabove}{}
\newcommand{\chapterspaceabove}[1]{\renewcommand{\thechapterspaceabove}{#1}}

% Command to store the current whitespace below the chapter title box
% for all future chapters, can be changed at any time in the document
\newcommand{\thechapterspacebelow}{}
\newcommand{\chapterspacebelow}[1]{\renewcommand{\thechapterspacebelow}{#1}}

% Command to output the chapter title with optional background image
\newcommand{\outputchaptertitle}[2]{
  \begin{tikzpicture}[remember picture,overlay]
    % If a chapter image has been specified
    \expandafter\ifstrequal\expandafter{\thechapterimage}{}{}{
      % Output the chapter image
      \node[
        anchor=north west, % Anchor point on the image
        inner sep=0pt, % Inner padding
      ] at (current page.north west)
      {\includegraphics[width=\paperwidth]{\thechapterimage}};
    }
    % Box with the chapter title
    \draw[anchor=west] (current page.north west) node [
      anchor=north west, % Anchor point of the chapter box
      xshift=\Gm@lmargin, % Horizontal distance from the left side of the page
      yshift=-\thechapterspaceabove, % Vertical distance from the top
      % of the page
      line width=2pt, % Border line thickness
      rounded corners=0pt, % Rounded corners amount
      draw=DarkCyan, % Border line color
      fill=black!5, % Box background color
      fill opacity=0.6, % Background transparency
      text opacity=1, % Text transparency
      inner ysep=12.5pt, % Inner vertical padding
      inner xsep=20pt, % Inner horizontal padding
      align=flush left, % Text alignment inside box
      text width=1.2\linewidth, % Box width (wider than page to go
      % off the right side)
      font=\huge\sffamily\bfseries, % Font styling for chapter title
    ]
    {\parbox{0.85\linewidth}{\strut\raggedright\expandafter\ifstrequal\expandafter{#1}{}{}{#1.
    }#2\vspace{-3pt}}}; % Chapter title in a fixed width box for wrapping
  \end{tikzpicture}
}

% Numbered chapters
\titleformat
{\chapter} % Section type being modified
[block] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\outputchaptertitle{\thechapter}{#1}} % Format of the whole section
{} % Format of the section label
{0cm} % Space between the title and label
{} % Code before the label
[] % Code after the label

% Unnumbered chapters
\titleformat
{name=\chapter, numberless} % Section type being modified
[block] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\outputchaptertitle{}{#1}} % Format of the whole section
{} % Format of the section label
{0cm} % Space between the title and label
{} % Code before the label
[] % Code after the label

\titlespacing*{\chapter}{0pt}{0pt}{\thechapterspacebelow} % Spacing
% around section titles, the order is: left, before and after

%-------------------------------------------

\titleformat
{\section} % Section type being modified
[block] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\bfseries\sffamily\Large} % Format of the whole section
{\llap{\textcolor{DarkCyan}{\thesection}\hspace{1em}}#1} % Format of the
% section label
{0cm} % Space between the title and label
{} % Code before the label
[] % Code after the label

\titleformat
{name=\section, numberless} % Section type being modified
[block] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\bfseries\sffamily\Large} % Format of the whole section
{#1} % Format of the section label
{0cm} % Space between the title and label
{} % Code before the label
[] % Code after the label

\titlespacing*{\section}{0pt}{12pt}{6pt} % Spacing around section
% titles, the order is: left, before and after

%-------------------------------------------

\titleformat
{\subsection} % Section type being modified
[block] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\bfseries\sffamily\large} % Format of the whole section
{\llap{\textcolor{DarkCyan}{\thesubsection}\hspace{1em}}#1} % Format of
% the section label
{0cm} % Space between the title and label
{} % Code before the label
[] % Code after the label

\titleformat
{name=\subsection, numberless} % Section type being modified
[block] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\bfseries\sffamily\large} % Format of the whole section
{#1} % Format of the section label
{0cm} % Space between the title and label
{} % Code before the label
[] % Code after the label

\titlespacing*{\subsection}{0pt}{12pt}{4pt} % Spacing around section
% titles, the order is: left, before and after

%-------------------------------------------

\titleformat
{\subsubsection} % Section type being modified
[block] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\bfseries\sffamily} % Format of the whole section
{\llap{{\thesubsubsection}\hspace{1em}}#1} % Format of the section label
{0cm} % Space between the title and label
{} % Code before the label
[] % Code after the label

\titleformat
{name=\subsubsection, numberless} % Section type being modified
[block] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\bfseries\sffamily} % Format of the whole section
{#1} % Format of the section label
{0cm} % Space between the title and label
{} % Code before the label
[] % Code after the label

\titlespacing*{\subsubsection}{0pt}{8pt}{4pt} % Spacing around
% section titles, the order is: left, before and after

%-------------------------------------------

\titleformat
{\paragraph} % Section type being modified
[runin] % Shape type, can be: hang, block, display, runin,
% leftmargin, rightmargin, drop, wrap, frame
{\bfseries\sffamily} % Format of the whole section
{} % Format of the section label
{0cm} % Space between the title and label
{#1} % Code before the label
[] % Code after the label

\titlespacing*{\paragraph}{0pt}{0pt}{6pt} % Spacing around section
% titles, the order is: left, before and after

%----------------------------------------------------------------------------------------
%  TABLE OF CONTENTS
%----------------------------------------------------------------------------------------

\usepackage{titletoc} % Required for manipulating the table of contents

\setcounter{tocdepth}{2} % Display down to subsections in the table of contents

\contentsmargin{0cm} % Removes the default right margin

%------------------------------------------------

% Styling of numbered parts in the table of contents
\newcommand{\tocentrypartnumbered}[1]{%
  \setlength\fboxsep{0pt}% Remove box padding
  \contentslabel[%
    % Part number box
    \colorbox{DarkCyan!20}{% Background color
      \strut\parbox[c][.7cm]{1.1cm}{% Box size
        \color{DarkCyan!70}\Large\sffamily\bfseries\centering\thecontentslabel%
        % Part number
      }%
    }%
    \hspace{4pt}%
    % Part title box
    \colorbox{DarkCyan!40}{% Background color
      \strut\parbox[c][.7cm]{\linewidth-1.25cm}{% Box size
        \centering\Large\sffamily #1% Part title
      }%
    }%
  ]{1.25cm}
}

% Styling of unnumbered parts in the table of contents
\newcommand{\tocentrypartunnumbered}[1]{%
  \setlength\fboxsep{0pt}% Remove box padding
  \contentslabel[%
    % Part title box
    \colorbox{DarkCyan!40}{% Background color
      \strut\parbox[c][.7cm]{\linewidth}{% Box size
        \centering\Large\sffamily #1% Part title
      }%
    }%
  ]{1.25cm}
}

\titlecontents{part} % Section type being modified
[1.25cm] % Left indentation
{\addvspace{20pt}\Large\sffamily\bfseries\hypersetup{linkcolor=black}}
% Before code
{\tocentrypartnumbered} % Formatting of numbered sections of this type
{\tocentrypartunnumbered} % Formatting of numberless sections of this type
{} % Formatting of the filler to the right of the heading and the page number
[] % After code

%------------------------------------------------

\titlecontents{chapter} % Section type being modified
[1.25cm] % Left indentation
{\addvspace{12pt}\large\sffamily\bfseries\hypersetup{linkcolor=DarkCyan}}
% Before code
{\color{DarkCyan}\contentslabel[\Large\thecontentslabel]{1.25cm}} %
% Formatting of numbered sections of this type
{} % Formatting of numberless sections of this type
{\color{DarkCyan!60}\normalsize\;\titlerule*[6pt]{.}\;\color{DarkBlue}\thecontentspage}
% Formatting of the filler to the right of the heading and the page number
[] % After code

%------------------------------------------------

\titlecontents{section} % Section type being modified
[1.25cm] % Left indentation
{\addvspace{3pt}\sffamily\bfseries} % Before code
{\contentslabel[\thecontentslabel]{1.25cm}} % Formatting of numbered
% sections of this type
{} % Formatting of numberless sections of this type
{~{\normalfont\titlerule*[6pt]{.}}~\thecontentspage} % Formatting of
% the filler to the right of the heading and the page number
[] % After code

%------------------------------------------------

\titlecontents{subsection} % Section type being modified
[1.25cm] % Left indentation
{\addvspace{1pt}\sffamily\small} % Before code
{\contentslabel[\thecontentslabel]{1.25cm}} % Formatting of numbered
% sections of this type
{} % Formatting of numberless sections of this type
{~\titlerule*[6pt]{.}~\thecontentspage} % Formatting of the filler to
% the right of the heading and the page number
[] % After code

%------------------------------------------------

\titlecontents{subsubsection} % Section type being modified
[1.75cm] % Left indentation
{\sffamily\small} % Before code
{\contentslabel[\thecontentslabel]{1.75cm}} % Formatting of numbered
% sections of this type
{} % Formatting of numberless sections of this type
{~\titlerule*[6pt]{.}~\thecontentspage} % Formatting of the filler to
% the right of the heading and the page number
[] % After code

%------------------------------------------------

% List of figures entries
\titlecontents{figure} % Section type being modified
[0cm] % Left indentation
{\addvspace{2pt}\sffamily\small} % Before code
{\thecontentslabel\hspace*{1em}} % Formatting of numbered sections of this type
{} % Formatting of numberless sections of this type
{~\titlerule*[6pt]{.}~\thecontentspage} % Formatting of the filler to
% the right of the heading and the page number
[] % After code

%------------------------------------------------

% List of tables entries
\titlecontents{table} % Section type being modified
[0cm] % Left indentation
{\addvspace{2pt}\sffamily\small} % Before code
{\thecontentslabel\hspace*{1em}} % Formatting of numbered sections of this type
{} % Formatting of numberless sections of this type
{~\titlerule*[6pt]{.}~\thecontentspage} % Formatting of the filler to
% the right of the heading and the page number
[] % After code

%------------------------------------------------

\titlecontents{lchapter} % Chapter headings on part pages
[0cm] % Left indentation
{\addvspace{12pt}\large\sffamily\bfseries\hypersetup{linkcolor=DarkCyan}}
% Before code
{\color{DarkCyan}\contentslabel[\Large\thecontentslabel]{1.25cm}} %
% Formatting of numbered sections of this type
{\color{DarkCyan}} % Formatting of numberless sections of this type
{~\color{DarkCyan!60}\normalsize\titlerule*[6pt]{.}~\color{DarkBlue}\thecontentspage}
% Formatting of the filler to the right of the heading and the page number

%------------------------------------------------

\titlecontents{lsection} % Section headings on part pages
[0cm] % Left indentation
{\sffamily\small} % Before code
{\contentslabel[\thecontentslabel]{1.25cm}} % Formatting of numbered
% sections of this type
{} % Formatting of numberless sections of this type
{~{\normalfont\titlerule*[6pt]{.}}~\thecontentspage} % Formatting of
% the filler to the right of the heading and the page number

%------------------------------------------------

\titlecontents{lsubsection} % Subsection headings on part pages
[0cm] % Left indentation
{\sffamily\footnotesize} % Before code
{\contentslabel[\thecontentslabel]{1.25cm}\hspace{0.5cm}} %
% Formatting of numbered sections of this type
{} % Formatting of numberless sections of this type
{~{\normalfont\titlerule*[6pt]{.}}~\thecontentspage} % Formatting of
% the filler to the right of the heading and the page number

%----------------------------------------------------------------------------------------
%  BIBLIOGRAPHY
%----------------------------------------------------------------------------------------

\usepackage[
  backend=biber, % Use the biber engine for compiling the bibliography
  bibstyle=numeric, % Main bibliography style
  citestyle=numeric, % In-text citation style
  sorting=nyt, % Sort references in the bibliography by name, then
  % year, then title
  sortcites=true, % If multiple citekeys are passed to a citation
  % command, sort them in the citation
  abbreviate=false, % Suppress abbreviations such as "Ed." for Editor
  backref=true, % List the page where references were cited in the bibliography
  defernumbers=true,
]{biblatex}

\defbibheading{bibempty}{} % Suppress default bibliography headings

%----------------------------------------------------------------------------------------
%  INDEX
%----------------------------------------------------------------------------------------

\usepackage{makeidx} % Required to make an index

\makeindex % Tells LaTeX to create the files required for indexing

% Modify the command to output the index to output the correctly
% styled Index name to the page headers
\patchcmd{\theindex}
{\MakeUppercase\indexname} % Find
{\sffamily\normalsize\bfseries\indexname} % Replace
{}
{}

%----------------------------------------------------------------------------------------
%   TABLES
%----------------------------------------------------------------------------------------

\usepackage{array} % Required for manipulating table elements

\newcolumntype{R}[1]{>{\raggedleft\arraybackslash}p{#1}} % Define a
% new right-aligned paragraph column type
\newcolumntype{L}[1]{>{\raggedright\arraybackslash}p{#1}} % Define a
% new left-aligned (no justification) paragraph column type
\newcolumntype{C}[1]{>{\centering\arraybackslash}p{#1}} % Define a
% new centered paragraph column type

\usepackage{booktabs} % Required for high quality horizontal rules in tables

% Remove gaps around table rules.
\setlength{\aboverulesep}{0pt}
\setlength{\belowrulesep}{0pt}

% Add extra row padding.
\setlength{\extrarowheight}{.75ex}

% Make rows alternate colors.
\rowcolors{2}{DarkCyan!10}{white}

%----------------------------------------------------------------------------------------
%   LISTS
%----------------------------------------------------------------------------------------

\usepackage{enumitem} % Required for list customization

\setlist{nolistsep, noitemsep} % Customize spacing inside and outside lists

\renewcommand{\labelenumi}{\arabic{enumi}.} % Customize the first
% level numbered list characters
\renewcommand{\labelenumii}{\alph{enumii}.} % Customize the second
% level numbered list characters
\renewcommand{\labelenumiii}{\roman{enumiii}.} % Customize the third
% level numbered list characters

% no topsep for enumerate and itemize
\setlist[1]{labelindent=\parindent}
\setlist[enumerate]{topsep=-6pt}
\setlist[itemize]{topsep=-6pt}

%------------------------------------------------

\renewcommand{\labelitemi}{\raisebox{-2pt}{\Large \textbullet}} %
% Customize the first level bullet point character
\renewcommand{\labelitemii}{--} % Customize the second level bullet
% point character
\renewcommand{\labelitemiii}{$\circ$} % Customize the third level
% bullet point character

%----------------------------------------------------------------------------------------
%  LINKS
%----------------------------------------------------------------------------------------

\usepackage{hyperref}

\hypersetup{
  colorlinks=true, % Whether to color links (a thin box is output
  % around links if this is false)
  %hidelinks, % Hide the default boxes around links
  urlcolor=DarkCyan, % Color for \url and \href links
  linkcolor=DarkCyan, % Color for \ref/\nameref links
  citecolor=DarkCyan, % Color for reference citations like \cite{}
  hyperindex=true, % Adds links from the page numbers in the index to
  % the relevant page
  linktoc=all, % Link from section names and page numbers in the
  % table of contents
}

%----------------------------------------------------------------------------------------
%  BOOKMARKS
%----------------------------------------------------------------------------------------

\usepackage{bookmark} % Required for customizing PDF bookmarks

\bookmarksetup{
  open, % Open all bookmark drawers automatically
  numbered, % Add section numbers to bookmarks
  depth=3, % Show bookmarks down to subsubsections (matches tocdepth)
  addtohook={%
    \ifnum\bookmarkget{level}=-1 % Customize part bookmarks
    \bookmarksetup{color=DarkCyan, bold}% Bold and colored
    \fi
    \ifnum\bookmarkget{level}=0 % Customize chapter bookmarks
    \bookmarksetup{bold}% Bold
    \fi
  }
}

%----------------------------------------------------------------------------------------
%  TITLE PAGE
%----------------------------------------------------------------------------------------

\renewcommand{\titlepage}[2]{
  \thispagestyle{empty} % Suppress headers and footers on the title page

  \begin{tikzpicture}[remember picture, overlay]
    \node [inner sep=0pt] at (current page.center) {#1}; % Background image
    \node [anchor=center, inner sep=1.25cm, rectangle,
      fill=DarkCyan!30!white, fill opacity=0.6, text opacity=1, minimum
      height=0.2\paperheight, minimum width=\paperwidth, text
    width=0.8\paperwidth] at (current page.center) {#2}; % Title
    % highlight box with title(s) and author(s)
  \end{tikzpicture}

  \newpage
}

%----------------------------------------------------------------------------------------
%  THEOREM STYLES
%----------------------------------------------------------------------------------------

\usepackage{amsmath, amsfonts, amssymb, amsthm} % For math equations,
% theorems, symbols, etc

\renewcommand{\qedsymbol}{$\blacksquare$} % Redefine the QED symbol
% to be a filled square vs. the default unfilled square

%------------------------------------------------

% Cyan theorem number and optional black title with padding above and below
\newtheoremstyle{DarkCyannum} % Theorem style name
{6pt} % Space above
{6pt} % Space below
{\normalfont} % Body font
{} % Indent amount
{} % Theorem head font
{} % Punctuation after theorem head
{0.25em} % Space after theorem head
{\small\sffamily\bfseries\color{DarkCyan}\thmname{#1}~\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}
  % Theorem text (e.g. Theorem 2.1)
\thmnote{\the\thm@notefont\sffamily\bfseries\color{black}---~#3.\hspace{0.25em}}}
% Optional theorem note

%------------------------------------------------

% Cyan theorem number and optional black title with no padding above and below
\newtheoremstyle{DarkCyannumbox} % Theorem style name
{0pt} % Space above
{0pt} % Space below
{\normalfont} % Body font
{} % Indent amount
{} % Theorem head font
{} % Punctuation after theorem head
{0.25em} % Space after theorem head
{\small\sffamily\bfseries\color{DarkCyan}\thmname{#1}~\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}
  % Theorem text (e.g. Theorem 2.1)
\thmnote{\the\thm@notefont\sffamily\bfseries\color{black}---~#3.\hspace{0.25em}}}
% Optional theorem note

\newtheoremstyle{FireBricknumbox} % Theorem style name
{0pt} % Space above
{0pt} % Space below
{\normalfont} % Body font
{} % Indent amount
{} % Theorem head font
{} % Punctuation after theorem head
{0.25em} % Space after theorem head
{\small\sffamily\bfseries\color{FireBrick}\thmname{#1}~\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}
  % Theorem text (e.g. Theorem 2.1)
\thmnote{\the\thm@notefont\sffamily\bfseries\color{black}---~#3.\hspace{0.25em}}}
% Optional theorem note

\newtheoremstyle{VioletRednumbox} % Theorem style name
{0pt} % Space above
{0pt} % Space below
{\normalfont} % Body font
{} % Indent amount
{} % Theorem head font
{} % Punctuation after theorem head
{0.25em} % Space after theorem head
{\small\sffamily\bfseries\color{MediumVioletRed}\thmname{#1}~\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}
  % Theorem text (e.g. Theorem 2.1)
\thmnote{\the\thm@notefont\sffamily\bfseries\color{black}---~#3.\hspace{0.25em}}}
% Optional theorem note

%------------------------------------------------

% Black theorem number and optional black title no padding above and below
\newtheoremstyle{blacknumex} % Theorem style name
{6pt} % Space above
{0pt} % Space below
{\normalfont} % Body font
{} % Indent amount
{} % Theorem head font
{} % Punctuation after theorem head
{0.25em} % Space after theorem head
{\small\sffamily\bfseries{\raisebox{1.25pt}{\tiny\ensuremath{\blacksquare}}}~\thmname{#1}~\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}
  % Theorem text (e.g. Theorem 2.1)
\thmnote{\the\thm@notefont\sffamily\bfseries---~#3.\hspace{0.25em}}}
% Optional theorem note

%------------------------------------------------

% Black theorem number and optional black title padding above and below
\newtheoremstyle{blacknumbox} % Theorem style name
{0pt} % Space above
{0pt} % Space below
{\normalfont} % Body font
{} % Indent amount
{} % Theorem head font
{} % Punctuation after theorem head
{0.25em} % Space after theorem head
{\small\sffamily\bfseries\thmname{#1}~\thmnumber{\@ifnotempty{#1}{}\@upn{#2}}
  % Theorem text (e.g. Theorem 2.1)
\thmnote{\the\thm@notefont\sffamily\bfseries---~#3.\hspace{0.25em}}}
% Optional theorem note

%------------------------------------------------

% Set the theorem style for each type of theorem-like environment by
% placing it under the theorem style you would like to use for it

% Orange theorem number and optional black title with padding above and below
\theoremstyle{DarkCyannum}
\newtheorem{proposition}{Tvrzení}[chapter] % Propositions, the
% first argument is the theorem name, the second the theorem title
% used before the number and the third optional argument is whether
% to number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)

% Orange theorem number and optional black title with no padding above and below
\theoremstyle{DarkCyannumbox}
\newtheorem{lemmaT}{Lemma}[chapter] % Lemmata, the first
% argument is the lemma name, the second the theorem title used
% before the number and the third optional argument is whether to
% number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)
\newtheorem{theoremeT}{Věta}[chapter] % Theorems, the first
% argument is the theorem name, the second the theorem title used
% before the number and the third optional argument is whether to
% number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)
\newtheorem{problem}{Úloha}[chapter] % Problems, the first argument
% is the theorem name, the second the theorem title used before the
% number and the third optional argument is whether to number under
% chapters (e.g. 2.1) or sections (e.g. 2.1.1)
\newtheorem{exerciseT}{Cvičení}[chapter] % Exercises, the first
% argument is the theorem name, the second the theorem title used
% before the number and the third optional argument is whether to
% number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)

\theoremstyle{FireBricknumbox}
\newtheorem{warningT}{Výstraha}[chapter] % Exercises, the first
% argument is the theorem name, the second the theorem title used
% before the number and the third optional argument is whether to
% number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)

\theoremstyle{VioletRednumbox}
\newtheorem{hardExerciseT}{Těžké cvičení}[chapter] % Hard Exercises, the first
% argument is the theorem name, the second the theorem title used
% before the number and the third optional argument is whether to
% number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)

% Black theorem number and optional black title no padding above and below
\theoremstyle{blacknumex}
\newtheorem{exampleT}{Příklad}[chapter] % Examples, the first
% argument is the theorem name, the second the theorem title used
% before the number and the third optional argument is whether to
% number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)
\newtheorem{parableT}{Příměr}[chapter] % Examples, the first
% argument is the theorem name, the second the theorem title used
% before the number and the third optional argument is whether to
% number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)
\newtheorem{notation}{Značení}[chapter] % Notations, the first
% argument is the theorem name, the second the theorem title used
% before the number and the third optional argument is whether to
% number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)
\newtheorem{vocabulary}{Vocabulary}[chapter] % Vocabularies, the
% first argument is the theorem name, the second the theorem title
% used before the number and the third optional argument is whether
% to number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)

% Black theorem number and optional black title with padding above and below
\theoremstyle{blacknumbox}
\newtheorem{definitionT}{Definice}[chapter] % Definitions, the
% first argument is the theorem name, the second the theorem title
% used before the number and the third optional argument is whether
% to number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)
\newtheorem{corollaryT}{Důsledek}[chapter] % Corollaries, the first
% argument is the theorem name, the second the theorem title used
% before the number and the third optional argument is whether to
% number under chapters (e.g. 2.1) or sections (e.g. 2.1.1)

%----------------------------------------------------------------------------------------
%  COLORED THEOREM BOXES
%----------------------------------------------------------------------------------------

\RequirePackage[framemethod=default]{mdframed} % Required for
% creating colored boxes used for theorems, definitions, exercises
% and corollaries

% Theorem box
\newmdenv[
  skipabove=12pt, % Whitespace above box
  skipbelow=12pt, % Whitespace below box
  backgroundcolor=black!5, % Background color
  linecolor=DarkCyan, % Border color
  linewidth=1pt,
  innerleftmargin=10pt, % Inside left margin width
  innerrightmargin=10pt, % Inside right margin width
  innertopmargin=20pt, % Inside top margin height
  innerbottommargin=10pt, % Inside bottom margin height
  leftmargin=0cm, % Outside left margin width
  rightmargin=0cm % Outside right margin width
]{tBox}

% Exercise box
\newmdenv[
  skipabove=12pt, % Whitespace above box
  skipbelow=12pt, % Whitespace below box
  rightline=false, % Right line visible
  leftline=true, % Left line visible
  topline=false, % Top line visible
  bottomline=false, % Bottom line visible
  linecolor=DarkCyan, % Line color
  linewidth=4pt, % Line width
  backgroundcolor=DarkCyan!10, % Background color
  innerleftmargin=10pt, % Inside left margin width
  innerrightmargin=10pt, % Inside right margin width
  innertopmargin=20pt, % Inside top margin height
  innerbottommargin=10pt, % Inside bottom margin height
  leftmargin=0cm, % Outside left margin width
  rightmargin=0cm % Outside right margin width
]{eBox}

% Hard Exercise box
\newmdenv[
  skipabove=12pt, % Whitespace above box
  skipbelow=12pt, % Whitespace below box
  rightline=false, % Right line visible
  leftline=true, % Left line visible
  topline=false, % Top line visible
  bottomline=false, % Bottom line visible
  linecolor=MediumVioletRed, % Line color
  linewidth=4pt, % Line width
  backgroundcolor=MediumVioletRed!10, % Background color
  innerleftmargin=10pt, % Inside left margin width
  innerrightmargin=10pt, % Inside right margin width
  innertopmargin=20pt, % Inside top margin height
  innerbottommargin=10pt, % Inside bottom margin height
  leftmargin=0cm, % Outside left margin width
  rightmargin=0cm % Outside right margin width
]{heBox}

% Definition box
\newmdenv[
  skipabove=12pt, % Whitespace above box
  skipbelow=12pt, % Whitespace below box
  rightline=false, % Right line visible
  leftline=true, % Left line visible
  topline=false, % Top line visible
  bottomline=false, % Bottom line visible
  linecolor=DarkCyan, % Border color
  linewidth=4pt, % Border width
  innerleftmargin=10pt, % Inside left margin width
  innerrightmargin=10pt, % Inside right margin width
  innertopmargin=20pt, % Inside top margin height
  innerbottommargin=10pt, % Inside bottom margin height
  leftmargin=0cm, % Outside left margin width
  rightmargin=0cm % Outside right margin width
]{dBox}

% Warning box
\newmdenv[
  skipabove=12pt, % Whitespace above box
  skipbelow=12pt, % Whitespace below box
  rightline=false, % Right line visible
  leftline=true, % Left line visible
  topline=false, % Top line visible
  bottomline=false, % Bottom line visible
  linecolor=FireBrick, % Line color
  linewidth=4pt, % Line width
  backgroundcolor=FireBrick!10, % Background color
  innerleftmargin=10pt, % Inside left margin width
  innerrightmargin=10pt, % Inside right margin width
  innertopmargin=20pt, % Inside top margin height
  innerbottommargin=10pt, % Inside bottom margin height
  leftmargin=0cm, % Outside left margin width
  rightmargin=0cm % Outside right margin width
]{wBox}

% Corollary box
\newmdenv[
  skipabove=7pt, % Whitespace above box
  skipbelow=7pt, % Whitespace below box
  rightline=false, % Right line visible
  leftline=true, % Left line visible
  topline=false, % Top line visible
  bottomline=false, % Bottom line visible
  linecolor=gray, % Line color
  linewidth=4pt, % Line width
  backgroundcolor=black!5, % Background color
  innerleftmargin=5pt, % Inside left margin width
  innerrightmargin=5pt, % Inside right margin width
  innertopmargin=5pt, % Inside top margin height
  innerbottommargin=5pt, % Inside bottom margin height
  leftmargin=0cm, % Outside left margin width
  rightmargin=0cm % Outside right margin width
]{cBox}

% Creates an environment for each type of theorem and assigns it a
% theorem text style from the THEOREM STYLES block above and a
% colored box from above
\newenvironment{lemma}{
  \begin{tBox}
  \begin{lemmaT}}{
    \end{lemmaT}
\end{tBox}}
\newenvironment{theorem}{
  \begin{tBox}
  \begin{theoremeT}}{
    \end{theoremeT}
\end{tBox}}
\newenvironment{exercise}{
  \begin{eBox}
  \begin{exerciseT}}{
    \end{exerciseT}
\end{eBox}}
\newenvironment{hardExercise}{
  \begin{heBox}
  \begin{hardExerciseT}}{
    \end{hardExerciseT}
\end{heBox}}
\newenvironment{warning}{
  \begin{wBox}
  \begin{warningT}}{
    \end{warningT}
\end{wBox}}
\newenvironment{definition}{
  \begin{dBox}
  \begin{definitionT}}{
    \end{definitionT}
\end{dBox}}
\newenvironment{example}{
\begin{exampleT}}{
\end{exampleT}}
\newenvironment{parable}{
\begin{parableT}}{
\end{parableT}}
\newenvironment{corollary}{
  \begin{cBox}
  \begin{corollaryT}}{
    \end{corollaryT}
\end{cBox}}

%----------------------------------------------------------------------------------------
%  REMARK ENVIRONMENT
%----------------------------------------------------------------------------------------

\newenvironment{remark}{%
  \par\small % Reduce font size for remarks
  \vspace{4pt} % Vertical whitespace
  \begin{adjustwidth}{35pt}{25pt} % Left and right padding
    \hspace{-2.5pt}%
    \begin{tikzpicture}[overlay]
      \node[draw=DarkCyan!60,line
        width=1pt,circle,fill=DarkCyan!25,font=\sffamily\bfseries,inner
      sep=3pt,outer sep=0pt] at (-15pt,0pt){\textcolor{DarkCyan}{P}}; %
      % Orange R in a circle
    \end{tikzpicture}
    \advance\baselineskip -1pt% Reduce line spacing
  }{%
  \end{adjustwidth}
}

%----------------------------------------------------------------------------------------
%   COLORED BOXES FOR HIGHLIGHT
%----------------------------------------------------------------------------------------

\usepackage{tcolorbox}
\tcbset{
  sharp corners,
  colback = DarkCyan!10,
  before skip = 7pt,    % add extra space before the box
  after skip = 7pt,      % add extra space after the box
  halign = center,
  add to width=-20pt,
  center
}
\newtcolorbox{highlightBox}{
  colframe = DarkCyan,
  boxrule = -0.3pt,
  toprule = 3pt, % top rule weight
  bottomrule = 3pt, % bottom rule weight
  fontupper = \bfseries
}

%----------------------------------------------------------------------------------------
%   LOAD PACKAGES THAT CLASH WITH OTHER PACKAGES
%----------------------------------------------------------------------------------------

\usepackage{tikz} % Required for drawing custom shapes and
\usepackage{circuitikz} % Logic circuits.
\usepackage{tkz-euclide} % 2D drawings
% positioning elements absolutely on the page
\usetikzlibrary{shapes.geometric,arrows.meta,positioning,decorations.markings}
\ctikzset{logic ports=ieee} % European gates.

%----------------------------------------------------------------------------------------
%   HELPFUL COMMANDS AND MACROS
%----------------------------------------------------------------------------------------

\newcommand{\clr}[1]{\textcolor{FireBrick}{#1}}
\newcommand{\clb}[1]{\textcolor{RoyalBlue}{#1}}
\newcommand{\clg}[1]{\textcolor{ForestGreen}{#1}}
\newcommand{\clp}[1]{\textcolor{DarkViolet}{#1}}
\newcommand{\clc}[1]{\textcolor{DarkCyan}{#1}}

\newcommand{\N}{\mathbb{N}}
\newcommand{\Z}{\mathbb{Z}}
\newcommand{\Q}{\mathbb{Q}}
\newcommand{\R}{\mahtbb{R}}
\newcommand{\C}{\mathbb{C}}

% Make space between two immediate boxes smaller.
\newcommand{\lessboxspace}{\vspace*{-12pt}}
% Extra custom commands %
\newcommand{\myref}[2]{\hyperref[#2]{#1~\ref*{#2}}}
\newcommand{\alert}[1]{\textcolor{DarkCyan}{#1}}
