%%%%%%%%%% Document class parameters %%%%%%%%%%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{geodrep}[2023/03/13 Report Class]
\DeclareOption{10pt}{
  \PassOptionsToClass{\CurrentOption}{extreport}
}
\DeclareOption{12pt}{
  \PassOptionsToClass{\CurrentOption}{extreport}
}
\DeclareOption{14pt}{
  \PassOptionsToClass{\CurrentOption}{extreport}
}
\DeclareOption{a4paper}{
  \PassOptionsToPackage{\CurrentOption}{geometry}
}
\ExecuteOptions{12pt}
\ProcessOptions\relax
\LoadClass{extreport}

%%%%%%%%%% page %%%%%%%%%%
\usepackage{geometry} % Размеры страницы
\geometry{paper=a4paper,headsep=10pt,left=2cm,right=1cm,top=2cm,bottom=2cm}
\usepackage{fancyhdr}
\fancypagestyle{plain}{
  \fancyhf{}
  \renewcommand{\headrulewidth}{0pt}
  \fancyfoot[R]{\thepage}
}
\pagestyle{fancy}
\renewcommand{\chaptermark}[1]{\markboth{\chaptertitlename\ \thechapter.\ #1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection.\ #1}{}}
\fancyhf{}
\fancyfoot[R]{\thepage}
\fancyhead[R]{\nouppercase{\rightmark}}
\fancyhead[L]{\nouppercase{\leftmark}}
\setlength{\headheight}{16pt}

%%%%%%%%%% packages %%%%%%%%%%
\usepackage{microtype}
\usepackage{setspace}
\usepackage{cmap}
\usepackage[T2A]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage[english,russian]{babel}
\usepackage{amsmath, amsfonts, amssymb, amsthm, commath} % Математика
\usepackage{bm}
\usepackage{makeidx}
\usepackage{graphicx}
\usepackage{blindtext} % Заполнение текстом
\usepackage{catchfile}
\usepackage{tikz}
\usepackage{etoolbox}
\usepackage{verbatim}
\patchcmd{\verbatim@input}{\@verbatim}{\footnotesize\linespread{1}\@verbatim}{}{}
\usepackage{fancyvrb}
\usepackage{hhline}
\usepackage{indentfirst} % Отступ первого абзаца
\usepackage{enumerate}
\usepackage[figure,table,page,bib,chapter,app]{totalcount}
\usepackage{totcount}
\usepackage{lastpage}
\usepackage{fontawesome5}
\usepackage[ampersand]{easylist}
\usepackage{enumitem} % Нет вертикальных промежутков
\renewcommand{\labelenumii}{\labelenumi\arabic{enumii}}
\renewcommand{\labelenumiii}{\labelenumii.\arabic{enumiii}}
%\renewcommand{\labelenumiiii}{\labelenumiii.\arabic{enumiiii}}
\setlist[description]{leftmargin=\parindent}
\setlist{nolistsep}   % в нумерованном списке
\usepackage[
bookmarks=true,
colorlinks=true,
unicode=true,
urlcolor=black,
linkcolor=black,
anchorcolor=black,
citecolor=black,
menucolor=black,
filecolor=black,
breaklinks=true,
]{hyperref}
\hypersetup{final}
\usepackage{xurl}
\usepackage{pdflscape}
\usepackage{afterpage}
\usepackage{textcomp}
\usepackage{iitem}
\usepackage{makecell}
\usepackage{titlesec}
\usepackage{ulem}
\usepackage{array}
\usepackage{gensymb}
\usepackage{dirtree} % Дерево каталогов
\usepackage{float} % Работа с "плавающими" объектами. Указывать H вместо h!
\usepackage{longtable}
\usepackage{tabu} % Расширенная работа с таблицами
\usepackage{tabulary}
\usepackage{tabularx}
\usepackage{multirow} % Работа с ячейками таблиц
\usepackage{xspace}
%\usepackage[draft]{todonotes}
\usepackage{ifthen}
\usepackage{caption}
\usepackage{subcaption}
\usepackage{pdfpages}
\usepackage[toc,page,header]{appendix}

% Длинное тире в качестве разделителя
\DeclareCaptionLabelSeparator*{emdash}{\space\textemdash\space}
\DeclareCaptionLabelSeparator*{parenthesis}{)\space}

% Между подписью и рисунком 10pt
\captionsetup[figure]{position=bottom,justification=centering,labelsep=emdash,aboveskip=10pt,belowskip=0pt,position=bottom}
\captionsetup[subfigure]{labelformat=simple,labelsep=parenthesis}
\captionsetup[table]{position=top,aboveskip=5pt,labelsep=emdash,belowskip=0pt}
\addto\captionsrussian{\def\figurename{Рисунок}}
\renewcommand{\p@subfigure}{\thefigure\,}
\renewcommand{\thesubfigure}{\asbuk{subfigure}}

% Новые команды
\newcommand{\blankdate}{<<\lin{0.7cm}>>~\lin{3cm}~20\lin{0.5cm}~г.\xspace}
\newcommand{\lin}[1]{\rule{#1}{0.4pt}}
\newcommand{\g}{\textdegree}
\newcommand{\m}{\textasciiacute}
\newcommand{\s}{\textacutedbl}
\newcommand{\alert}[1]{\colorbox{red}{\textcolor{green}{\textbf{#1}}}}
\newcommand{\executors}{
  \chapter*{Список исполнителей}
}
\renewcommand{\abstract}{
  \chapter*{Реферат}
}
\newcommand{\introduction}{
  \chapter*{Введение}
  \addcontentsline{toc}{chapter}{Введение} % временная мера, потом что-нибудь
}
\newcommand{\normref}{
  \chapter*{Нормативные ссылки}
}
\newcommand{\definitions}{
  \chapter*{Определения}
}
\newcommand{\abbreviations}{
  \chapter*{Обозначения и сокращения}
}
\newcommand{\conclusion}{
  \chapter*{Заключение}
  \addcontentsline{toc}{chapter}{Заключение} % временная мера, потом что-нибудь
}

% Переназначение
\renewcommand{\labelitemi}{--}
\renewcommand{\baselinestretch}{1.15}
\renewcommand{\appendixpagename}{Приложения}
\renewcommand{\appendixtocname}{Приложения}
\renewcommand{\appendix}{\par
  \if@chapter@pp
  \addtocounter{app}{1}
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \gdef\@chapapp{\appendixname}%
  \gdef\thechapter{\Asbuk{chapter}}
\else
  \addtocounter{app}{1}
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
\gdef\thesection{\@Alph\c@chapter}
\fi
}
\def\Hy@chapterstring{chapter}
\def\Hy@appendixstring{appendix}
\def\Hy@chapapp{\Hy@chapterstring}
\let\Hy@org@appendix\appendix
\def\appendix{%
  \Hy@org@appendix
  \if@chapter@pp
    \gdef\theHchapter{\Alph{chapter}}%
  \else
    \gdef\theHsection{\Alph{section}}%
  \fi
  \xdef\Hy@chapapp{\Hy@appendixstring}%
}

\renewcommand{\tableofcontents}{
  \markboth{}{}
  \chapter*{\contentsname}
  \@starttoc{toc}
}

% Настройки
\sloppy

%
\newcommand{\tn}[3]{\multicolumn{1}{#1>{\centering\arraybackslash}m{#2}|}{#3}}

\newcounter{colnum}
\setcounter{colnum}{1}

\newcommand{\getcn}{\thecolnum \stepcounter{colnum}}

\newcommand{\cn}[3]{\multicolumn{1}{#1c|}{#2} #3 }

% Единица длины для колонок в таблице
\newlength{\tw}
\newcommand{\twtotab}[1]{\setlength\tw{\textwidth-#1\tabcolsep-#1\tabcolsep-\arrayrulewidth-#1\arrayrulewidth} \setcounter{colnum}{1}}

%\newcommand

\setcounter{secnumdepth}{3}

\titleformat{\chapter}[block]{\filright\Large\bfseries}{\chaptertitlename\ \thechapter.}{0.5cm}{\indent}[]
\titleformat{\section}[hang]{\filright\large\bfseries}{\thesection}{0.5cm}{}[]
\titleformat{\subsection}[hang]{\filright\bfseries}{\thesubsection}{0.5cm}{\indent}[]
\titleformat{\subsubsection}[hang]{\filright\bfseries}{\thesubsubsection}{0.5cm}{\indent}[]
 
% Настройка вертикальных и горизонтальных отступов
\titlespacing{\chapter}{0pt}{0pt}{*2}
\titlespacing{\section}{\parindent}{*2}{*2}
\titlespacing{\subsection}{\parindent}{*2}{*2}
\titlespacing{\subsubsection}{\parindent}{*2}{*2}

%библиография
\newdimen\bibindent
\renewenvironment{thebibliography}[1]{
  \markboth{}{}
 \chapter*{\bibname}\addcontentsline{toc}{chapter}{\bibname}%
 \list{\@biblabel{\@arabic\c@enumiv}}%
      {\settowidth\labelwidth{\@biblabel{1}}%
       \leftmargin\labelwidth
       \advance\leftmargin\labelsep
       \@openbib@code
       \usecounter{enumiv}%
       \let\p@enumiv\@empty
       \renewcommand\theenumiv{\@arabic\c@enumiv}}%
 \sloppy\clubpenalty4000\widowpenalty4000%
 \sfcode`\.\@m
}{
 \setcounter{bib}{\c@enumiv}%
 \def\@noitemerr
 {\@latex@warning{Empty `thebibliography' environment}}%
 \endlist
}
\renewcommand\@biblabel{}%
\setlength\bibindent{1.5em}

% Точки после номеров в библиографии. Несовместимо с natbib! -- Коротков И.
\renewcommand*{\@biblabel}[1]{\hfill#1.}

% Счётчик источников
\newcounter{bib}
\setcounter{bib}{0}
% Признак наличия приложений: если app = 1, то приложения есть
% (необходим для отображения общего числа приложений)
\newcounter{app}
\setcounter{app}{0}

% Название министерства
\newcommand*{\ministryName}[1]{\gdef\@ministryName{#1}}
\newcommand*{\@ministryName}{НАЗНВАНИЕ ОРГАНА\xspace}
% Название службы
\newcommand*{\serviceName}[1]{\gdef\@serviceName{#1}}
\newcommand*{\@serviceName}{НАЗВАНИЕ СЛУЖБЫ\xspace}
% Полное название организации
\newcommand*{\orgFullName}[1]{\gdef\@orgFullName{#1}}
\newcommand*{\@orgFullName}{Полное название организации\xspace}
% Краткое название организации
\newcommand*{\orgShortName}[1]{\gdef\@orgShortName{#1}}
\newcommand*{\@orgShortName}{Сокращенное название\xspace}
% Должность утверждающего отчёт
\newcommand*{\ratifierPost}[1]{\gdef\@ratifierPost{#1}}
\newcommand*{\@ratifierPost}{Должность утверждающего\xspace}
% Имя утверждающего отчёт
\newcommand*{\ratifierName}[1]{\gdef\@ratifierName{#1}}
\newcommand*{\@ratifierName}{И.~О.~Фамилия\xspace}
% Дата утверждения
\newcommand*{\ratifierDate}[1]{\gdef\@ratifierDate{#1}}
\newcommand*{\@ratifierDate}{\today\xspace}
% Тип отчета
\newcommand*{\reportType}[1]{\gdef\@reportType{#1}}
\newcommand*{\@reportType}{ОТЧЁТ\xspace}
% Название работы
\newcommand*{\workName}[1]{\gdef\@workName{#1}}
\newcommand*{\@workName}{о ...\xspace}
% Название отчета
\newcommand*{\reportName}[1]{\def\@reportName{#1}}
\newcommand*{\@reportName}{\xspace}
% Дополнительное название отчета
\newcommand*{\addReportName}[1]{\gdef\@addReportName{#1}}
\newcommand*{\@addReportName}{\xspace}
% Номер том
\newcommand*{\volumeNumber}[1]{\gdef\@volumeNumber{#1}}
\newcommand*{\@volumeNumber}{}
% Должность начальника
\newcommand*{\managerPost}[1]{\gdef\@managerPost{#1}}
\newcommand*{\@managerPost}{}
% Имя начальника
\newcommand*{\managerName}[1]{\gdef\@managerName{#1}}
\newcommand*{\@managerName}{}
% Должность первого исполнителя
\newcommand*{\firstExecutorPost}[1]{\gdef\@firstExecutorPost{#1}}
\newcommand*{\@firstExecutorPost}{}
% Имя первого исполнителя
\newcommand*{\firstExecutorName}[1]{\gdef\@firstExecutorName{#1}}
\newcommand*{\@firstExecutorName}{}
% Должность второго исполнителя
\newcommand*{\secondExecutorPost}[1]{\gdef\@secondExecutorPost{#1}}
\newcommand*{\@secondExecutorPost}{}
% Имя второго исполнителя
\newcommand*{\secondExecutorName}[1]{\gdef\@secondExecutorName{#1}}
\newcommand*{\@secondExecutorName}{}
% Должность третьего исполнителя
\newcommand*{\thirdExecutorPost}[1]{\gdef\@thirdExecutorPost{#1}}
\newcommand*{\@thirdExecutorPost}{}
% Имя третьего исполнителя
\newcommand*{\thirdExecutorName}[1]{\gdef\@thirdExecutorName{#1}}
\newcommand*{\@thirdExecutorName}{}
% Дата подписания начальником
\newcommand*{\managerDate}[1]{\gdef\@managerDate{#1}}
\newcommand*{\@managerDate}{\today\xspace}
% Дата подписания первым исполнителем
\newcommand*{\firstExecutorDate}[1]{\gdef\@firstExecutorDate{#1}}
\newcommand*{\@firstExecutorDate}{\today\xspace}
% Дата подписания вторым исполнителем
\newcommand*{\secondExecutorDate}[1]{\gdef\@secondExecutorDate{#1}}
\newcommand*{\@secondExecutorDate}{\today\xspace}
% Дата подписания третьим исполнителем
\newcommand*{\thirdExecutorDate}[1]{\gdef\@thirdExecutorDate{#1}}
\newcommand*{\@thirdExecutorDate}{\today\xspace}
% Город
\newcommand*{\reportCity}[1]{\gdef\@reportCity{#1}}
\newcommand*{\@reportCity}{Город\xspace}
% Год
\newcommand*{\reportYear}[1]{\gdef\@reportYear{#1}}
\newcommand*{\@reportYear}{\the\year\xspace}

\newcommand{\signature}[4]{%
  \ifthenelse{\equal{#1}{}}
    {}
    {
      \begin{minipage}[t]{0.5\textwidth}
        #2 
      \end{minipage}\hfill
      \begin{minipage}[t]{0.5\textwidth}
        \begin{flushright}
          \lin{4cm}~#1\\ \medskip
          #3 
        \end{flushright}
      \end{minipage}\\
      #4
    }
}

\newcommand{\volume}[2]{%
  \ifthenelse{\equal{#1}{}}
  {}{\bigskip Том #1\\ #2}
}

\renewcommand*{\maketitle}{%
\begin{titlepage}

\noindent\centering\normalsize\@ministryName

\noindent\centering\textbf{\@serviceName}

\noindent\centering\@orgFullName

\noindent\centering(\@orgShortName)

\bigskip
\bigskip

\begin{minipage}[t]{0.25\textwidth}
%УДК~\textnumero~\hrulefill

%Инв.~\textnumero\hrulefill
\end{minipage}
\hfill
\begin{minipage}[t]{0.4\textwidth}
%{\centering <<УТВЕРЖДАЮ>>\\}
%\begin{flushleft}
%  \@ratifierPost
%\end{flushleft}

%\bigskip
%\lin{3cm}~\@ratifierName

%\medskip
%\@ratifierDate

\end{minipage}

\vfill
\begin{center}
\bfseries

\@reportType

\@workName{}

\bigskip
\@reportName{}

\bigskip
\@addReportName{}

\volume{\@volumeNumber}{}

\mdseries
\end{center}

\vfill

\signature
  {\@managerName}
  {\@managerPost}
  {\@managerDate}
  {\bigskip\bigskip}

\signature
  {\@firstExecutorName}
  {\@firstExecutorPost}
  {\@firstExecutorDate}
  {\bigskip\bigskip}
\ifx&\@firstExecutorName&
\else
  \signature
    {\@secondExecutorName}
    {\@secondExecutorPost}
    {\@secondExecutorDate}
    {\bigskip\bigskip}
\fi
\ifx&\@thirdExecutorName&
\else
  \signature
    {\@thirdExecutorName}
    {\@thirdExecutorPost}
    {\@thirdExecutorDate}
    {}
\fi

\vfill
\@reportCity \@reportYear

\end{titlepage}
}

\endinput
