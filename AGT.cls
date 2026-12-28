\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{agt}[2021/10/14 Applied General Topology Class
(J. Rodriguez-Lopez)]

%\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
%\ProcessOptions

\LoadClass[twoside,10pt,reqno]{amsart}

\usepackage{latexsym}
\usepackage{amsfonts}
\usepackage{amscd}
\usepackage{epsfig}
\usepackage[cp850]{inputenc}
\usepackage[english]{babel}
\usepackage{ifthen}
\usepackage{graphicx}
\usepackage{float}
\usepackage{srcltx}
\usepackage[usenames,dvipsnames]{xcolor}
\usepackage[switch*,pagewise]{lineno}
\usepackage[colorlinks,linkcolor=blue,citecolor=red,urlcolor=NavyBlue,bookmarks=true,pdfborder={0 0 0}]{hyperref}

\usepackage{amstext}
\usepackage{syntonly}


\usepackage{amsmath}
\usepackage{amssymb}


\textheight 19cm
\textwidth 12cm
\footskip 40pt

\usepackage{amsthm}

\usepackage{orcidlink}


%===============COUNTERS

\newcounter{pageini}
\newcounter{pagefin}
\newcounter{ac}              % Address counter
\setcounter{ac}{1}

%==============ENVIRONMENT RESULTS




\theoremstyle{plain}

\newtheorem{theorem}{Theorem}[section]
\newtheorem{corollary}[theorem]{Corollary}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{claim}[theorem]{Claim}
\newtheorem{axiom}[theorem]{Axiom}
\newtheorem{conjecture}[theorem]{Conjecture}
\newtheorem{fact}[theorem]{Fact}
\newtheorem{hypothesis}[theorem]{Hypothesis}
\newtheorem{assumption}[theorem]{Assumption}
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{criterion}[theorem]{Criterion}
\newtheorem{problem}[theorem]{Problem}
\newtheorem{principle}[theorem]{Principle}
\newtheorem{algorithm}[theorem]{Algorithm}
\newtheorem{question}[theorem]{Question}
\newtheorem{note}[theorem]{Note}




\theoremstyle{definition}
\newtheorem{example}[theorem]{Example}
\newtheorem{examples}[theorem]{Examples}
\newtheorem{definition}[theorem]{Definition}


\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}
\newtheorem{remarks}[theorem]{Remarks}
\newtheorem{comment}[theorem]{Comment}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%SECCIONES

%Esto lo hago para que en cada sección, la numeración de las ecuaciones empiece
% en 1

\def\section{\setcounter{equation}{0}\@startsection{section}{1}%
  \z@{.7\linespacing\@plus\linespacing}{.5\linespacing}%
  {\normalfont\scshape\centering}}

\renewcommand{\theequation}{\thesection.\arabic{equation}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%5


\newcommand{\arttitle}{}
\newcommand{\arttitlecab}{}
\newcommand{\artauthorcab}{}
\newcommand{\rec}{\ensuremath{\bullet\bullet}}
\newcommand{\acc}{\ensuremath{\bullet\bullet}}
\newcommand{\artauthors}{}
\newcommand{\oldauthors}{}
\newcommand{\aux}{}
\renewcommand{\emptyset}{\varnothing}
\setcounter{tocdepth}{0}
\newcommand{\l@arti}{\vskip0.5cm\@dottedtocline{0}{1.5em}{2.3em}}

\def\pageno=\thepage
\def\advancepageno{ifnum\pageno<0 \global\advance\pageno by -1
           \else\global\advance\pageno by 1 \fi}









\renewcommand{\thanks}[1]{\renewcommand{\thefootnote}{\fnsymbol{footnote}}\footnotemark\footnotetext{#1}}

\renewcommand{\title}[2]{
\setcounter{section}{0}
\begin{center} {\LARGE\bf #1}\end{center}\bigskip
\bigskip
\renewcommand{\arttitle}{#1}\renewcommand{\arttitlecab}{#2}}


\renewcommand{\author}[2]{\begin{center} {\sc #1}
\end{center}\vspace{0.5cm}\renewcommand{\artauthorcab}{#2}
\setcounter{footnote}{0}}






\def\addressnormal[#1]#2{\noindent $^\alph{ac}$ \footnotesize\textsf{#2}~(\texttt{#1})\normalsize\addtocounter{ac}{1}}

\def\addresssinemail#1{\noindent $^\alph{ac}$ \footnotesize\textsf{#1}\normalsize\addtocounter{ac}{1}}

\def\addresss[#1]#2{\noindent\footnotesize\textsf{#2}~(\texttt{#1})\normalsize\addtocounter{ac}{1}}

\def\address{\@ifnextchar[{\addressnormal}{\addresssinemail}}

\newenvironment{ack}{\vspace{1cm} \noindent\textsc{Acknowledgements.~}\slshape}%
{\vspace*{0.7cm}}


\newcommand{\dates}[2]{\renewcommand{\rec}{#1}\renewcommand{\acc}{#2}}



\renewcommand{\maketitle}{\relax}




\def\@bibliosize{\small}
\def\@historysize{\small}
\def\@keywordsize{\small}
\def\@overaddressskip{2pt}
\def\@titlesize{\Large\bfseries}
\def\@authorsize{\large}
\def\@keywordheading{{\it Key words: \ }}
\def\@addressstyle{\small\itshape}
\def\@captionsize{\small}
\def\@tablecaptionsize{\@captionsize}
\def\@figurecaptionsize{\@captionsize}
\def\@tablesize{\small}
\def\@keywordwidth{.8\textwidth}
\def\@abstractwidth{.8\textwidth}





\renewenvironment{abstract}{\vspace*{0.7cm}\hspace*{0.3cm}\begin{minipage}{10cm}\noindent\textsc{Abstract}
\vspace*{0.2cm}
\hrule width 11.3cm\vspace*{0.2cm}\hspace*{1cm}\begin{minipage}{10cm}\noindent\hspace*{-0.1cm}\slshape\small}{\vspace*{0.2cm}\end{minipage}\hspace*{1cm}\\\hrule\end{minipage}\vspace*{0.5cm}\AtEndDocument{\label{End}}\thispagestyle{firstagtpage}}

\renewenvironment{keywords}{\hspace*{0.3cm}{\textsc{Keywords:} }\begin{minipage}[t]{9cm}\small\slshape}%
{\end{minipage}\vspace*{0.5cm}}

\newenvironment{MSC}{\hspace*{0.35cm}{\textsc{2020 MSC:} }\begin{minipage}[t]{9cm}\small\slshape}%
{\end{minipage}\medskip\pagestyle{agt}}


\newcommand{\editor}[1]{\vspace*{0.2cm}\begin{center}
{\slshape\scriptsize Communicated by #1}
\end{center}\vspace*{-0.2cm}}





%This makes the "Applied General Topology" heading for the
%firstpage.




\newsavebox{\agttext}
\sbox{\agttext}{\small\textsc{Applied General Topology}}
\newlength{\agtlength}
\settowidth{\agtlength}{\usebox{\agttext}}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% ESTOS COMANDOS PERMITEN PONER LA NUMERACION
% DE LOS ARTICULOS DE LA REVISTA

\newcommand{\agtvol}{\ensuremath{\bullet}}
\newcommand{\journalvol}[1]{\renewcommand{\agtvol}{#1}}
\newcommand{\agtno}{\ensuremath{\bullet}}
\newcommand{\journalno}[1]{\renewcommand{\agtno}{#1}}
\newcommand{\agtyear}{\ensuremath{\bullet\bullet\bullet\bullet}}
\newcommand{\journalyear}[1]{\renewcommand{\agtyear}{#1}}
\newcommand{\doinumber}{\ensuremath{\bullet\bullet\bullet}}
\newcommand{\agtdoi}{\textsl{doi:10.4995/agt.\doinumber}}
\newcommand{\doi}[2]{\renewcommand{\agtdoi}{\href{#1}{\textsl{#2}}}}




\newcommand{\pageini}{\ensuremath{\bullet\bullet}}
\newcommand{\pagefin}{\ensuremath{\bullet\bullet}}

\newcommand{\pagesagt}[1]{\setcounter{page}{#1}\renewcommand{\pageini}{\thepage}\renewcommand{\pagefin}{\pageref{End}}}

%%%%%%%%%%%%%%%%HEADER AND FOOTER
\usepackage{fancyhdr}
\renewcommand{\headrulewidth}{0pt}
\fancypagestyle{agt}{\fancyhf[FL]{\tiny\copyright\hspace*{0.05cm}  \textsf{AGT, UPV,} \agtyear}
\fancyhf[FR]{ \scriptsize\textsl{ Appl. Gen. Topol. \agtvol, no. \agtno}\hspace*{0.4cm}\begin{minipage}{0.01\textwidth}
\rule{0.5pt}{12pt}
\end{minipage}\small\textbf{\thepage}}
\fancyhf[FC]{}
\fancyhf[ECH]{\scriptsize{\artauthorcab}}
\fancyhf[OCH]{\scriptsize{\arttitlecab}}
\fancyhf[LH,RH]{}}

\fancypagestyle{firstagtpage}{\fancyhf[FC]{\slshape\scriptsize Received \rec ~-- Accepted \acc}\fancyhf[H]{}\fancyhf[FR,FL]{}}

%\fancypagestyle{firstagtpage}{\fancyhf[FC]{\slshape\scriptsize Received \rec ~-- Accepted \acc\\[6pt]Communicated by E. Indur\'ain}\fancyhf[H]{}\fancyhf[FR,FL]{}}


\pagestyle{agt}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\newcommand{\agttitle}{
%\newdimen\mybaseline
%\mybaseline=\baselineskip
$\begin{array}{l@{\hspace{3cm}}r}
%\@@line
\parbox{\agtlength}{\leftline{\mbox{\epsfig{file=agtlogo.pdf,height=1.5cm}}}
}& \hfill\parbox{\agtlength}{\rightline{\scriptsize\textsl{ Appl. Gen. Topol. \agtvol, no. \agtno~(\agtyear), \pageini -\pagefin}}
\rightline{\scriptsize\agtdoi}
\rightline{\tiny\copyright\hspace*{0.05cm}  \textsf{AGT, UPV,} \agtyear}
}
%\@@line
\end{array}$\vspace{1.5cm}\\}


%\setlength{\baselineskip}{8pt}
%\setlength{\baselineskip}{\mybaseline}
%\renewcommand{\baselinestretch}{\mybaseline}
%\vspace{2 pc}
%\renewcommand{\baselinestretch}{1.1}




\endinput
