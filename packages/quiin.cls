%%
%% Customizations for abnTeX2 (http://abnTeX2.googlecode.com)
%% QuIIN - Quantum Information and Innovation Network
%%
%% This work may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either version 1.3
%% of this license or (at your option) any later version.
%% The latest version of this license is in
%%   http://www.latex-project.org/lppl.txt
%% and version 1.3 or later is part of all distributions of LaTeX
%% version 2005/12/01 or later.
%%
%% This work has the LPPL maintenance status `maintained'.
%% 
%% The Current Maintainer of this work is Nelson Alves Ferreira Neto,
%% Contact: nelson.neto@fieb.org
%%
%% Further information about abnTeX2 is available at
%% https://br.mirrors.cicku.me/ctan/macros/latex/contrib/abntex2/doc/abntex2.pdf
%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{packages/quiin}[2025/08/12 v1.3.7 QuIIN class based on abnTeX2 - Reports and Theses for Quantum Information and Innovation Network]
\RequirePackage{xifthen}
\RequirePackage{ifxetex}        % Checks if compilation is by xetex
\RequirePackage{ifluatex}       % Checks if compilation is by luatex

%================================================================================
% Declaracao de opcoes
%================================================================================
% Opcoes:
% 	qualificacao:   Formata documento para qualificacao
%	doutorado:      Formata documento para tese de doutorado
% 	mestrado:       Formata documento para dissertacao de mestrado
% 	pre-defesa:     Formata documento para versao de defesa (utilizado apenas para versao completa)
%   pos-defesa:     Formata documento para versao final (utilizado apenas para versao completa)
%   impressao:      Formata documento para versao de impressao
% -------------------------------------------------------------------------------

\DeclareOption*{%
    \PackageWarning{icmc}{Unknown option ‘\CurrentOption’}%
}

\newboolean{opt-qualificacao}
\setboolean{opt-qualificacao}{false}
\DeclareOption{qualificacao}{
    \setboolean{opt-qualificacao}{true}
}

\newboolean{opt-doutorado}
\DeclareOption{doutorado}{
    \setboolean{opt-doutorado}{true}
}
\DeclareOption{mestrado}{
    \setboolean{opt-doutorado}{false}
}
\ExecuteOptions{doutorado}

\newboolean{opt-pre-defesa}
\DeclareOption{pre-defesa}{
    \setboolean{opt-pre-defesa}{true}
}
\DeclareOption{pos-defesa}{
    \setboolean{opt-pre-defesa}{false}
}
\ExecuteOptions{pos-defesa}

\newboolean{opt-impressao}
\setboolean{opt-impressao}{false}
\newcommand{\colorlinks}{true}
\DeclareOption{impressao}{
    \setboolean{opt-impressao}{true}
    \renewcommand{\colorlinks}{false}
}

% Repassa demais opcoes a abntex	
\DeclareOption*{%
  \PassOptionsToClass{\CurrentOption}{abntex2}%
}

% Repassa os tres idiomas principais para o pacote Babel
\PassOptionsToPackage{spanish, english, brazil}{babel}

\ProcessOptions\relax


%================================================================================
% Heranca da classe `abntex2' e inclusao de pacotes e arquivos necessarios
%================================================================================
\LoadClass[% -- opcoes da classe memoir --
	12pt,				% tamanho da fonte
	openright,			% capitulos comecam em pagina impar (insere pagina vazia caso preciso)
	oneside,			% para impressao em verso e anverso. Oposto a oneside
	a4paper,			% tamanho do papel. 
	chapter=TITLE		% titulos de capitulos convertidos em letras maiusculas
	]{abntex2}
	
%================================================================================
% Fundamental packages
%================================================================================
\RequirePackage{geometry}
\RequirePackage{morewrites}     % Resolve o erro “No room for a new \write”
\RequirePackage{cmap}			% Mapear caracteres especiais no PDF
\RequirePackage{lmodern}		% Usa a fonte Latin Modern.
\RequirePackage{lastpage}		% Usado pela Ficha catalografica
\RequirePackage{indentfirst}	% Indenta o primeiro paragrafo de cada secao.
\RequirePackage{color, xcolor}  % Controle das cores
\RequirePackage{colortbl}       % Controle das cores das celulas da tabela(utilizado no titulo)
\RequirePackage{graphicx}       % Inclusao de graficos
\RequirePackage{caption}        % Pacote para definicao dos captions
\RequirePackage{subcaption}     % Pacote para definicao dos subcaptions(ambientes de subfigures)
\RequirePackage{microtype} 		% para melhorias de justificacao
\RequirePackage{pdfpages}       % Inclusao de arquivos PDF
\RequirePackage{hyphenat}       % Pacote para retirar a hifenizacao do preambulo
\RequirePackage{xstring}        % Pacate para manipulacao de Strings
\RequirePackage{etoolbox}       % Pacote utilizado para armazenamento de resumos
\RequirePackage{amsthm, amsfonts, amsmath, amssymb} % Pacote para a definicao dos ambientes matematicos
\RequirePackage{mathptmx}       % Usando times para equacoes, opcional
\RequirePackage{listings}       % Pacote para formatacao de diversos codigos fontes
\RequirePackage{algorithm, algpseudocode}  % Pacote para escrever algoritmos em pseudo-codigo
\RequirePackage{nomencl}        % Pacote para criacao da Lista de Siglas
\RequirePackage[noredefwarn,translate=babel,nonumberlist,style=list,toc]{glossaries}	 % Pacote para gerar o glossario
\RequirePackage[brazilian,hyperpageref]{backref} % Paginas com as citacoes na bibl
\RequirePackage{float}          % Pacote para criacao de novos ambientes
\RequirePackage[alf,bibjustif,abnt-etal-text=it,abnt-repeated-author-omit=yes,abnt-emphasize=bf,abnt-etal-cite=3,abnt-etal-list=0]{abntex2cite}   % Citacoes padrao ABNT
\RequirePackage{environ}        % Pacote para definicao de ambientes
\RequirePackage[absolute]{textpos} % Pacote para posicionamento do texto
\RequirePackage{eso-pic}        % Pacote para incluir imagem de fundo
\RequirePackage{adjustbox}      % Pacote para ajuste do tamanho do nome do autor na capa

\RequirePackage{xparse, expl3} % para para armazenar dinamicamente as linhas de uma tabela

%================================================================================
% Configurando a pagina
%================================================================================

\geometry{a4paper, left=2cm, top=4cm, right=2cm, bottom=3cm}

%================================================================================
% Comando auxiliares
%================================================================================

% Comando para marcar texto para revisao
\newcommand{\rev}[1]{\textcolor{red}{[#1]}}

% Legendas utilizadas em Figuras / Tabelas / Etc.
\newcommand{\fautor}{\legend{Fonte: Elaborada pelo autor.}}
\newcommand{\fadaptada}[2][]{\legend{Fonte: Adaptada de \citeonline[#1]{#2}.}}
\newcommand{\fdireta}[2][]{\legend{Fonte: \citeonline[#1]{#2}.}}
\newcommand{\fdadospesquisa}{\legend{Fonte: Dados da pesquisa.}}

\addto\captionsenglish{% ingles
    % Legendas utilizadas em Figuras / Tabelas / Etc.
    \renewcommand{\fautor}{\legend{Source: Elaborated by the author.}}
    \renewcommand{\fadaptada}[1]{\legend{Source: Adapted from \citeonline{#1}.}}
    \renewcommand{\fdireta}[1]{\legend{Source: \citeonline{#1}.}}
    \renewcommand{\fdadospesquisa}{\legend{Source: Research data.}}
}

% Automatiza o processo de aspas
\newcommand{\aspas}[1]{``{#1}''}

% Palavras-chave do resumo
\newcommand{\palavraschave}{}

%================================================================================
% Pacote para criacao da lista de tabela do relatorio
%================================================================================
\providecommand{\imprimirprojeto}{}
\newcommand{\projeto}[1]{\renewcommand{\imprimirprojeto}{#1}}%

\providecommand{\imprimirelaborado}{}
\newcommand{\elaborado}[1]{\renewcommand{\imprimirelaborado}{#1}}%

\providecommand{\imprimirrevisado}{}
\newcommand{\revisado}[1]{\renewcommand{\imprimirrevisado}{#1}}%

\providecommand{\imprimirnomedoc}{}
\newcommand{\nomedoc}[1]{\renewcommand{\imprimirnomedoc}{#1}}%

\providecommand{\imprimiraprovado}{}
\newcommand{\aprovado}[1]{\renewcommand{\imprimiraprovado}{#1}}%

\providecommand{\imprimirresponsavel}{}
\newcommand{\responsavel}[1]{\renewcommand{\imprimirresponsavel}{#1}}%

%================================================================================
% Abbreviations and acronyms list setup
%================================================================================

% Set label width for acronym list
\setlength{\nomlabelwidth}{0.15\hsize} 
% Separate abbreviations from definitions with dots
\renewcommand{\nomlabel}[1]{#1 \hfill}
\setlength{\nomitemsep}{-.05in} 
% Command required for acronym list creation
\makenomenclature
% Translate acronym list title
\renewcommand{\nomname}{\listadesiglasname}

% Command for registering acronyms
\def\sigla{\@ifstar\@sigla\@@sigla}
% Register only in acronym table
\def\@sigla#1#2{\nomenclature{#1}{#2}}          % \sigla*{}{} 
% Register and insert in document body
\def\@@sigla#1#2{#2 (#1)\nomenclature{#1}{#2}}  % \sigla{}{}

%================================================================================
% Glossary setup
%================================================================================
% Generate glossary index
\makeglossaries
% Translate glossary name
\addto\captionsbrazil{% portuguese-brazil
    \renewcommand{\glossaryname}{Gloss\'ario}
}

% Glossary definition counter
\newcounter{count_glossario}
% Command to simplify glossary word definition
\newcommand{\newword}[2]{%
    \stepcounter{count_glossario}% Increment glossary counter
    \newglossaryentry{Def.\arabic{count_glossario}}{%
        name={#1:},%
        description={#2},%
    }%
}

% Change glossary title format in table of contents
\ifthenelse{\boolean{ABNTEXupperchapter}}{
    \renewcommand{\glssettoctitle}[1]{%
        \renewcommand{\glossarytoctitle}{%
            \texorpdfstring{\MakeTextUppercase{\csname @glotype@#1@title\endcsname}}{\csname @glotype@#1@title\endcsname}
        }
    }
}{}

%================================================================================
% Citation packages configuration
%================================================================================

% Backref package configuration
\renewcommand{\backref}{}
% Citation texts
\addto\captionsbrazil{% portuguese-brazil
    \renewcommand*{\backreftwosep}{ e~} % between two items
    \renewcommand*{\backreflastsep}{ e~} % between last two items
    \renewcommand{\backrefpagesname}{Citado na(s) p{\'a}gina(s):~}
    \renewcommand*{\backrefalt}[4]{
        \ifcase #1 %
            Nenhuma cita{\c c}{\~a}o no texto.%
        \or
            Citado na p{\'a}gina #2.%
        \else
            Citado nas p{\'a}ginas #2.%
        \fi}%
}
\addto\captionsenglish{% english
    \renewcommand*{\backreftwosep}{ and~} % between two items
    \renewcommand*{\backreflastsep}{, and~} % between last two items
    \renewcommand{\backrefpagesname}{Cited on page(s):~}
    \renewcommand*{\backrefalt}[4]{
        \ifcase #1 %
            No citation.%
        \or
            Citation on page #2.%
        \else
            Citations on pages #2.%
        \fi}%
}

%================================================================================
% Definition/Modification of commonly used commands
%================================================================================

% Allows commands with @ in the name
\makeatletter

% Command to select the main language of the text
\providecommand{\imprimiridioma}{PT}
\newcommand{\idioma}[1]{
    \renewcommand{\imprimiridioma}{#1}
    \IfEq{\imprimiridioma}{EN}{}{
        \IfEq{\imprimiridioma}{PT}{}{
            \PackageError{ICMC}{Ilegal parameter of idioma}{
                Unknow language "#1"!
                Please, use "PT" to portuguese language or "EN" to english language. The option must be in uppercase.
            }
            \stop
        }
    }
}
% Check for Portuguese dialects
\newcommand*{\IfLangPortuguese}{%
  \iflanguage{brazil}\@firstoftwo\@secondoftwo%
}

% Command to set the title in Portuguese
\providecommand{\imprimirtituloPT}{}
\newcommand{\tituloPT}[1]{\renewcommand{\imprimirtituloPT}{#1}}%

% Command to set the title in English
\providecommand{\imprimirtituloEN}{}
\newcommand{\tituloEN}[1]{\renewcommand{\imprimirtituloEN}{#1}}%

% Command to set the main title according to language
\providecommand{\imprimirmaintitle}{}
\IfLangPortuguese{\renewcommand{\imprimirmaintitle}{\imprimirtituloPT}}{\renewcommand{\imprimirmaintitle}{\imprimirtituloEN}}

% Add title to captions
\addto\captionsenglish{% ingles
    \titulo{\imprimirtituloEN}
}
\addto\captionsbrazil{% portugues-brasil
    \titulo{\imprimirtituloPT}
}

% Command to set author gender (M = Male / F = Female)
\providecommand{\imprimirgenero}{M}
\newcommand{\genero}[1]{
    \renewcommand{\imprimirgenero}{#1}
    \IfEq{\imprimirgenero}{M}{}{
        \IfEq{\imprimirgenero}{F}{}{
            \PackageError{ICMC}{Ilegal parameter of genero}{
                Unknow gender "#1"!
                Please, use "M" or "F". The option must be in uppercase.
            }
            \stop
        }
    }
}

% Redefine the \date command from LaTeX
\renewcommand{\date}[3]{%
  \gdef\@day{#1}%
  \gdef\@month{#2}%
  \gdef\@year{#3}%
}

% Set the date
\date{\number\day}{\number\month}{\number\year}

% Redefine the ABNTex date command
\renewcommand{\data}[3]{%
    \date{#1}{#2}{#3}%
}

% Month name
\providecommand*{\Monthname}{}
\addto\captionsbrazil{
    \renewcommand\Monthname[1][EMPTY]{%
      \ifnum1=#1Janeiro\else
      \ifnum2=#1Fevereiro\else
      \ifnum3=#1Mar{\c c}o\else
      \ifnum4=#1Abril\else
      \ifnum5=#1Maio\else
      \ifnum6=#1Junho\else
      \ifnum7=#1Julho\else
      \ifnum8=#1Agosto\else
      \ifnum9=#1Setembro\else
      \ifnum10=#1Outubro\else
      \ifnum11=#1Novembro\else
      \ifnum12=#1Dezembro\else
      \fi\fi\fi\fi\fi\fi\fi\fi\fi\fi\fi\fi
    }
}
\addto\captionsenglish{% ingles
    \renewcommand\Monthname[1][EMPTY]{%
      \ifnum1=#1January\else
      \ifnum2=#1February\else
      \ifnum3=#1March\else
      \ifnum4=#1April\else
      \ifnum5=#1May\else
      \ifnum6=#1June\else
      \ifnum7=#1July\else
      \ifnum8=#1August\else
      \ifnum9=#1September\else
      \ifnum10=#1October\else
      \ifnum11=#1November\else
      \ifnum12=#1December\else
      \fi\fi\fi\fi\fi\fi\fi\fi\fi\fi\fi\fi
    }
}

% Option to display the list of figures
\newcommand{\incluilistadefiguras}{
  \gdef\@incluilistadefiguras{true}
}

% Option to display the list of tables
\newcommand{\incluilistadetabelas}{
  \gdef\@incluilistadetabelas{true}
}

% Option to display the list of acronyms
\newcommand{\incluilistadesiglas}{
  \gdef\@incluilistadesiglas{true}
}

% Option to display the list of symbols
\newcommand{\incluilistadesimbolos}{
  \gdef\@incluilistadesimbolos{true}
}

% Option to display the list of charts
\newcommand{\incluilistadequadros}{
  \gdef\@incluilistadequadros{true}
}

% Option to display the list of algorithms
\newcommand{\incluilistadealgoritmos}{
  \gdef\@incluilistadealgoritmos{true}
}

% Option to display the list of source codes
\newcommand{\incluilistadecodigos}{
  \gdef\@incluilistadecodigos{true}
}

% Command to include the catalog card
\newboolean{opt-fichacatalografica}
\setboolean{opt-fichacatalografica}{false}
\newcommand{\incluifichacatalografica}[1]{
    % Incluir um arquivo externo como ficha catalografica
    \setboolean{opt-fichacatalografica}{true}%
    \gdef\@arquivofichacatalografica{#1}%
}


%================================================================================
% Mathematical environments definition
%================================================================================

\providecommand*{\theoremaname}{Theorem}
\providecommand*{\proposicaoname}{Proposition}
\providecommand*{\lemaname}{Lemma}
\providecommand*{\corolarioname}{Corollary}
\providecommand*{\exemploname}{Example}
\providecommand*{\observacaoname}{Note}
\providecommand*{\definicaoname}{Definition}
\providecommand*{\demonstracaoname}{Demonstration}

\addto\captionsbrazil{% portuguese-brazil
    \renewcommand{\theoremaname}{Teorema}
    \renewcommand{\proposicaoname}{Proposi{\c c}{\~a}o}
    \renewcommand{\lemaname}{Lema}
    \renewcommand{\corolarioname}{Corol{\'a}rio}
    \renewcommand{\exemploname}{Exemplo}
    \renewcommand{\observacaoname}{Observa{\c c}{\~a}o}
    \renewcommand{\definicaoname}{Defini{\c c}{\~a}o}
    \renewcommand{\demonstracaoname}{Demonstra{\c c}{\~a}o}
}

\theoremstyle{definition}
\newtheorem{teorema}{\theoremaname}
\newtheorem{proposicao}{\proposicaoname}
\newtheorem{lema}{\lemaname}
\newtheorem{corolario}{\corolarioname}
\newtheorem{exemplo}{\exemploname}
\newtheorem{observacao}{\observacaoname}
\newtheorem{definicao}{\definicaoname}
\newenvironment{demonstracao}{\begin{proof}[\demonstracaoname]}{\end{proof}}

%================================================================================
% Floating environments for charts
%================================================================================

\newcommand{\listquadroname}{Lista de quadros}
\newcommand{\quadroname}{Quadro}
\newcommand{\quadrorefname}{Quadro}
\newcommand{\chartautorefname}{Quadro}

\addto\captionsenglish{% ingles
    \renewcommand{\listquadroname}{List of charts}
    \renewcommand{\quadroname}{Chart}
    \renewcommand{\quadrorefname}{Chart}
    \renewcommand{\chartautorefname}{Chart}
}

\newfloat{quadro}{htbp}{loq}[chapter]
\floatname{quadro}{\quadroname}
\floatstyle{plaintop}
\restylefloat{quadro}
\newlistof{listofquadros}{loq}{\listquadroname}
\newlistentry{quadro}{loq}{0}
\renewcommand{\thequadro}{\thechapter.\@arabic\c@quadro}
\setfloatadjustment{quadro}{\centering}

\renewcommand{\cftquadroname}{\quadroname\space}
\renewcommand*{\cftquadroaftersnum}{\hfill\textendash\hfill}

%================================================================================
% Floating environments for algorithms
%================================================================================

\newcommand{\listalgoritmoname}{Lista de algoritmos}
\newcommand{\algoritmoname}{Algoritmo}
\newcommand{\algoritmorefname}{Algoritmo}
\newcommand{\algorithmautorefname}{Algoritmo}

\addto\captionsenglish{% english
    \renewcommand{\listalgoritmoname}{List of algorithms}
    \renewcommand{\algoritmoname}{Algorithm}
    \renewcommand{\algoritmorefname}{Algorithm}
    \renewcommand{\algorithmautorefname}{Algorithm}
}

% Change label for pre-textual "List of algorithms"
\renewcommand{\listalgorithmname}{\listalgoritmoname}%
% Change default label name
\floatname{algorithm}{\algoritmoname}

% Configure "List of algorithms" according to ABNT rules (for abnTeX2)
\begingroup
  \let\newcounter\@gobble\let\setcounter\@gobbletwo
  \globaldefs\@ne \let\c@loldepth\@ne
  \newlistof{algorithmt}{loa}{\listalgorithmname}
  \newlistentry{algorithmt}{loa}{0}
\endgroup

\let\oldlistofalgorithms\listofalgorithms
\newcommand{\NEWnumberline}[1]{\hspace*{-12pt}\algoritmoname~#1~~\textendash~~}%
\renewcommand{\listofalgorithms}{%
  \let\OLDnumberline\numberline%
  \let\numberline\NEWnumberline%
  \oldlistofalgorithms%
  \let\numberline\OLDnumberline%
}%

% Create new "algoritmo" environment including "algorithm"
\newenvironment{algoritmo}[1][htb]{
  \begin{algorithm}[#1]%
}{\end{algorithm}}

%================================================================================
% Floating environments for source code
%================================================================================

\newcommand{\listcodigoname}{Lista de c{\'o}digos-fonte}
\newcommand{\codigoname}{C{\'o}digo-fonte}
\newcommand{\codigorefname}{C{\'o}digo-fonte}
\newcommand{\sourcecodeautorefname}{C{\'o}digo-fonte}

\addto\captionsenglish{% english
    \renewcommand{\listcodigoname}{List of source codes}
    \renewcommand{\codigoname}{Source code}
    \renewcommand{\codigorefname}{Source code}
    \renewcommand{\sourcecodeautorefname}{Source code}
}

% Change default label name
\renewcommand{\lstlistingname}{\codigoname}
% Change label for pre-textual "List of codes"
\renewcommand{\lstlistlistingname}{\listcodigoname}

% Configure "List of codes" according to ABNT rules (for abnTeX2)
\begingroup
  \let\newcounter\@gobble\let\setcounter\@gobbletwo
  \globaldefs\@ne \let\c@loldepth\@ne
  \newlistof{listings}{lol}{\lstlistlistingname}
  \newlistentry{lstlisting}{lol}{0}
\endgroup

\renewcommand{\cftlstlistingaftersnum}{\hfill\textendash\hfill}

\let\oldlstlistoflistings\lstlistoflistings
\renewcommand{\lstlistoflistings}{%
   \begingroup%
   \let\oldnumberline\numberline%
   \renewcommand{\numberline}{\lstlistingname\space\oldnumberline}%
   \oldlstlistoflistings%
   \endgroup%
}

% Configure line number symbol for listings
\def\lst@numbersymbol{}
\lst@Key{numbersymbol}{}{\def\lst@numbersymbol{#1}}
\lst@Key{numbers}{none}{%
    \let\lst@PlaceNumber\@empty
    \lstKV@SwitchCases{#1}%
    {%
      none:\\%
      left:\def\lst@PlaceNumber{%
        \llap{%
          \normalfont\lst@numberstyle{\thelstnumber\lst@numbersymbol}\kern\lst@numbersep%
        }%
      }\\%
        right:\def\lst@PlaceNumber{%
          \rlap{%
            \normalfont\kern\linewidth\kern\lst@numbersep\lst@numberstyle{\lst@numbersymbol\thelstnumber}%
          }%
        }%
    }{\PackageError{Listings}{Numbers #1 unknown}\@ehc}
}

% Create "codigo" environment styling "lstlisting"
\newcounter{countcodigo}
\setcounter{countcodigo}{1}
\lstnewenvironment{codigo}[1][]
  {\lstset{basicstyle=\ttfamily\ABNTEXfontereduzida,
            numbers=left, 
            numbersep=6pt,
            numberstyle=\ABNTEXfontereduzida,
            frame=tb,
            framerule=0.8pt,
            xleftmargin=20.25pt,
            framexleftmargin=21.25pt,
            framexbottommargin=5pt,
            framextopmargin=5pt,
            abovecaptionskip=10pt,
            numbersymbol=$:$,
            #1
          }
}
{\setcounter{countcodigo}{\value{lstnumber}}}

\addto\captionsbrazil{% portugues-brasil
    \algrenewcommand\algorithmicend{\textbf{fim}}
    \algrenewcommand\algorithmicdo{\textbf{fa{\c c}a}}
    \algrenewcommand\algorithmicwhile{\textbf{enquanto}}
    \algrenewcommand\algorithmicfor{\textbf{para}}
    \algrenewcommand\algorithmicif{\textbf{se}}
    \algrenewcommand\algorithmicthen{\textbf{ent{\~a}o}}
    \algrenewcommand\algorithmicelse{\textbf{sen{\~a}o}}
    \algrenewcommand\algorithmicreturn{\textbf{retorna}}
    \algrenewcommand\algorithmicfunction{\textbf{fun{\c c}{\~a}o}}
    \algrenewcommand\algorithmicforall{\textbf{para todo}}
    \algrenewcommand\algorithmicloop{\textbf{la{\c c}o}}
    \algrenewcommand\algorithmicrepeat{\textbf{repita}}
    \algrenewcommand\algorithmicuntil{\textbf{at{\'e}}}
    \algrenewcommand\algorithmicprocedure{\textbf{procedimento}}
    \algrenewcommand\algorithmicrequire{\textbf{Requer:}}
    \algrenewcommand\algorithmicensure{\textbf{Assegure:}}
}
\addto\captionsenglish{% english
    \algrenewcommand\algorithmicend{\textbf{end}}
    \algrenewcommand\algorithmicdo{\textbf{do}}
    \algrenewcommand\algorithmicwhile{\textbf{while}}
    \algrenewcommand\algorithmicfor{\textbf{for}}
    \algrenewcommand\algorithmicif{\textbf{if}}
    \algrenewcommand\algorithmicthen{\textbf{then}}
    \algrenewcommand\algorithmicelse{\textbf{else}}
    \algrenewcommand\algorithmicreturn{\textbf{return}}
    \algrenewcommand\algorithmicfunction{\textbf{function}}
    \algrenewcommand\algorithmicforall{\textbf{for all}}
    \algrenewcommand\algorithmicloop{\textbf{loop}}
    \algrenewcommand\algorithmicrepeat{\textbf{repeat}}
    \algrenewcommand\algorithmicuntil{\textbf{until}}
    \algrenewcommand\algorithmicprocedure{\textbf{procedure}}
    \algrenewcommand\algorithmicrequire{\textbf{Require:}}
    \algrenewcommand\algorithmicensure{\textbf{Ensure:}}
}

% Rearranja os finais de cada estrutura
\algrenewtext{EndWhile}{\algorithmicend\ \algorithmicwhile}
\algrenewtext{EndFor}{\algorithmicend\ \algorithmicfor}
\algrenewtext{EndIf}{\algorithmicend\ \algorithmicif}
\algrenewtext{EndFunction}{\algorithmicend\ \algorithmicfunction}

%================================================================================
% Comando para configurar os captions no documento
%================================================================================
\renewcommand{\ABNTEXfontereduzida}{\small} % Fonte reduzida para 11pt, conforme recomendacao da USP
\DeclareCaptionFont{ABNTEXfontereduzida}{\ABNTEXfontereduzida}
\captionsetup{position=above, labelfont=ABNTEXfontereduzida, font=ABNTEXfontereduzida}

\DeclareCaptionFormat{listing}{\hrule height.8pt depth0pt #1#2#3}
\captionsetup[lstlisting]{format=listing,singlelinecheck=false, margin=0pt,labelsep=endash,labelfont=bf, font=normalsize}
\captionsetup[algorithm]{singlelinecheck=false, margin=0pt,labelsep=endash,labelfont=bf, font=normalsize}


%================================================================================
% Lista de Simbolos
%================================================================================

% Comando para inserir simbolos na lista de simbolos
\newcommand{\simbolo}[2]{
  \addcontentsline{los}{simbolo}{\ensuremath{#1} --- #2}%
}

% Apresentacao dos simbolos na lista de simbolos
\newcommand\l@simbolo[2]{\par #1}

% Criacao da lista de simbolos
\newcommand{\inserelistadesimbolos}
{
  \@ifundefined{@incluilistadesimbolos}{}{
     \pretextualchapter{\listadesimbolosname}
     {\setlength{\parindent}{0cm}
       \@starttoc{los}
     }
     \clearpage
  }
}

%================================================================================
% Definicao de comandos a serem inseridos diretamente no inicio do documento
%================================================================================

\ExplSyntaxOn
% Criar uma sequência para armazenar as linhas da tabela
\seq_new:N \linharevisao

% Definir um comando para adicionar linhas dinamicamente
\NewDocumentCommand{\addrevisao}{ m m }{%
  \seq_gput_right:Nn \linharevisao {#1 & #2 }
  % \seq_gput_right:Nn \linharevisao {\multicolumn{1}{|l|}{\textbf{#1}} & \textbf{#2}} 
}

% Comando para imprimir a tabela
\NewDocumentCommand{\PrintTable}{}{
      \seq_use:Nn \linharevisao { \\ \hline }
}
\ExplSyntaxOff

\newcommand{\inseretabelaresumo}{
  \begin{capa}%
    
    \vspace{1cm}
    \centering%

    % Primeira tabela: tamanho fixo, fonte igual ao corpo do texto
    \begin{adjustbox}{width=0.8\textwidth}
    {\normalsize\selectfont % fonte igual ao corpo do texto
    \begin{tabular}{|p{2.6cm}|p{10.4cm}|}
      \hline
      \multicolumn{2}{|c|}{\textbf{\imprimirnomedoc}}    \\ \hline
      \textbf{Projeto}       & \imprimirprojeto          \\ \hline
      \textbf{Documento}     & \imprimirnomedoc          \\ \hline
      \textbf{Elaborado por} & 
        \begin{tabular}[t]{@{}l@{}}
          \StrSubstitute{\imprimirelaborado}{//}{\\}
        \end{tabular}
        \\ \hline
      \textbf{Revisado por}  & 
        \begin{tabular}[t]{@{}l@{}}
          \StrSubstitute{\imprimirrevisado}{//}{\\}
        \end{tabular}
        \\ \hline
      \textbf{Aprovado por}  & 
        \begin{tabular}[t]{@{}l@{}}
          \StrSubstitute{\imprimiraprovado}{//}{\\}
        \end{tabular}
        \\ \hline
    \end{tabular}
    }
    \end{adjustbox}

    % Espaço entre as tabelas
    \vspace{1.5em}

    % Segunda tabela: tamanho fixo, fonte igual ao corpo do texto
    \begin{adjustbox}{width=0.8\textwidth}
    {\normalsize\selectfont % fonte igual ao corpo do texto
    \begin{tabular}{|p{2.6cm}|p{10.4cm}|}
      \hline
      \multicolumn{2}{|c|}{\textbf{Revis{\~o}es}}              \\ \hline
      \textbf{Data} & \textbf{Descri{\c c}{\~a}o da Revis{\~a}o} \\ \hline
      \PrintTable 
      \\ \hline
    \end{tabular}
    }
    \end{adjustbox}
    
    \newpage
  \end{capa}  
}

\newcommand{\inserelistadefiguras}
{
  \@ifundefined{@incluilistadefiguras}{}{
    \pdfbookmark[0]{\listfigurename}{lof}
    \listoffigures*
    \clearpage
  }
}

\newcommand{\inserelistadetabelas}
{
  \@ifundefined{@incluilistadetabelas}{}{
    \pdfbookmark[0]{\listtablename}{lot}
    \listoftables*
    \clearpage
  }
}

\newcommand{\inserelistadesiglas}
{
  \@ifundefined{@incluilistadesiglas}{}{
    \pdfbookmark[0]{\listadesiglasname}{listadesiglas}
    % 2. Configuração da lista, agora sem espaços ao redor
    \setlist[description]{
        font=\normalfont,
        labelwidth=2cm,    % Ajustado para caber siglas maiores como 'CV-QKD'
        leftmargin=2.2cm,    % Ajustado para dar um pequeno espaço
        itemsep=0pt%,        % Espaço ENTRE os itens
    }
    
    \printglossary[nogroupskip, nonumberlist, nopostdot, type=\acronymtype, title=LISTA DE ABREVIATURAS E SIGLAS]
    %\printnomenclature
    \clearpage
  }
}

\newcommand{\inserelistadequadros}
{
  \@ifundefined{@incluilistadequadros}{}{
    \pdfbookmark[0]{\listquadroname}{loq}
    \listofquadros*
    \clearpage
  }
}

\newcommand{\inserelistadealgoritmos}
{
  \@ifundefined{@incluilistadealgoritmos}{}{
    \pdfbookmark[0]{\listalgoritmoname}{alg}
    \listofalgorithms
    \clearpage
  }
}

\newcommand{\inserelistadecodigos}
{
  \@ifundefined{@incluilistadecodigos}{}{
    \pdfbookmark[0]{\lstlistlistingname}{lol}
    \begin{KeepFromToc}
    \lstlistoflistings
    \end{KeepFromToc}
    \clearpage
  }
}

%================================================================================
% Configuracao da fonte utilizada na capa exigida pelo ICMC
%================================================================================

\newcommand{\@icmcFont}[2][]{\fontsize{#2}{#2}\ifthenelse{\isempty{#1}}{}{\fontspec[Mapping = tex-text, Path = packages/fonts/]{#1}}}

\ifthenelse{\boolean{luatex} \or \boolean{xetex}}{
  % Configuracao da fonte para a compilacao por XeLaTeX ou LuaLaTeX
  \RequirePackage{fontspec}
  \ifxetex
    \RequirePackage{xltxtra}
  \fi
    \newfontfamily{\arial}[
        Ligatures=TeX, % recommended
        Mapping         = tex-text,
        Path            = packages/fonts/,
        BoldFont        = *bd,
        ItalicFont      = *i,
        BoldItalicFont  = *bi]{arial}
    
    \newcommand\@icmcTitulo{\arial\bfseries}
    \newcommand\@icmcAutorCapa{\@icmcFont{14}\arial\bfseries}
    \newcommand\@icmcPrograma{\@icmcFont{11}\arial}
    \newcommand\@icmcTipoTrabalho{\@icmcFont{10}\arial}
    \newcommand\@icmcAutorFolhaRosto{\@icmcFont{13}\arial\bfseries}
    \newcommand\@icmcTituloFolhaRosto{\@icmcFont{17}\arial}
    \newcommand\@icmcOrientador{\@icmcFont{10}\arial}
    \newcommand\@icmcPreambulo{\@icmcFont{10}\arial}
    \newcommand\@icmcLocalData{\@icmcFont{11}\arial\bfseries}
    \newcommand\@icmcCarimbo{\@icmcFont{11}\arial}
    \newcommand\@icmcSVPG{\@icmcFont{8}\arial}
}{
    % Configuracao da fonte para a compilacao por pdfLaTeX
    \RequirePackage[T1]{fontenc}	    	% Selecao de codigos de fonte.
    \RequirePackage[utf8]{inputenc}		% Codificacao do documento (conversao automatica dos acentos)
      
    \newcommand\@icmcTitulo{\selectfont\usefont{T1}{phv}{b}{n}}
    \newcommand\@icmcAutorCapa{\fontsize{14pt}{1em}\selectfont\usefont{T1}{phv}{b}{n}}
    \newcommand\@icmcPrograma{\fontsize{11pt}{1em}\selectfont\usefont{T1}{phv}{m}{n}}
    \newcommand\@icmcTipoTrabalho{\fontsize{10pt}{1em}\selectfont\usefont{T1}{phv}{m}{n}}
    \newcommand\@icmcAutorFolhaRosto{\fontsize{13pt}{1em}\selectfont\usefont{T1}{phv}{b}{n}}
    \newcommand\@icmcTituloFolhaRosto{\fontsize{17pt}{1em}\selectfont\usefont{T1}{phv}{m}{n}}
    \newcommand\@icmcOrientador{\fontsize{10pt}{1em}\selectfont\usefont{T1}{phv}{m}{n}}
    \newcommand\@icmcPreambulo{\fontsize{10pt}{1em}\selectfont\usefont{T1}{phv}{m}{n}}
    \newcommand\@icmcLocalData{\fontsize{11pt}{1em}\selectfont\usefont{T1}{phv}{b}{n}}
    \newcommand\@icmcCarimbo{\fontsize{11pt}{1em}\selectfont\usefont{T1}{phv}{m}{n}}
    \newcommand\@icmcSVPG{\fontsize{8pt}{1em}\selectfont\usefont{T1}{phv}{m}{n}}
}


%================================================================================
% Configuracao do modelo de capa exigido pelo programa do ICMC
%================================================================================

% Configuracao para reduzir tamanho do Titulo da capa automaticamente
\NewEnviron{fittext}{\def\trysize{14pt}\retry}

\def\retry{%
  \expandafter\@firstofone
  {
    \edef\trysize{\the\dimexpr\trysize-0.1pt\relax}%
    \sbox0{%
      \begin{minipage}{144mm}%
        \linespread{1.0}
        \begingroup\edef\x{
          \endgroup\noexpand\fontsize{\trysize}{\trysize}\noexpand\@icmcTitulo%
        }%
        \x\BODY
      \end{minipage}%
    }%
  }%
  \dimen0=\dimexpr\ht0+\dp0\relax
  \ifdim\dimen0>.4\textwidth
    \expandafter\retry
  \else
    \expandafter\parindent0pt\begin{minipage}[c][47mm][c]{144mm}\usebox{0}\end{minipage}
  \fi
}
  
% alterando a capa
\renewcommand{\imprimircapa}{%
 
  \begin{capa}%
    \begin{textblock*}{144mm}(20mm,130mm)%
      \begin{fittext}
        \raggedright
        \textcolor{white}{
          \linespread{1.0}
          \fontsize{15}{12}\selectfont
          \textit{\nohyphens{\imprimirtitulo}} \\ [.5cm]
          \fontsize{20}{12}\selectfont
          \textbf{\textit{\textcolor{VerdeQUIIN}{\imprimirnomedoc}}} \\ [.5cm]
          \fontsize{15}{12}\selectfont
          \textit{\maxsizebox{125mm}{5mm}{\textit{\@day} de \Monthname[\@month] de \@year}}
        }
      \end{fittext}
    \end{textblock*}

    \begin{textblock*}{144mm}(30mm,250mm)%
        \begin{figure}[b]
            \centering
            \includegraphics[width=0.4\linewidth]{packages/senai-cimatec-branca.png}
        \end{figure}
    \end{textblock*}

    \AddToShipoutPictureBG*{\includegraphics[height=\paperheight]{packages/quiin-cover.png}}
    ~
  \end{capa}
}


\newcommand{\imprimirassinatura}{
\begin{capa}
  \clearpage
  \begin{fittext}
    \centering
    \textcolor{black}{
    \textit{\maxsizebox{125mm}{5mm}{Salvador-BA, \textit{\@day} de \Monthname[\@month] de \@year}}\\
    \textit{ } \\
    \rule{10cm}{0.1mm} \\
    \textit{\nohyphens{\imprimirresponsavel}} \\
    Responsável
    }
  \end{fittext}
  \end{capa}
      
}


%================================================================================
% Configuracao dos Estilo dos Capitulo
%================================================================================

\makechapterstyle{icmc}{%
  \renewcommand{\chapterheadstart}{} 
  
  % Secao secundaria (Section) Caixa baixa, Negrito
  \renewcommand*{\cftsectionfont}{\bfseries}
  % Secao terciaria (Subsection) Caixa baixa, Negrito, italico
  \renewcommand*{\cftsubsectionfont}{\itshape\bfseries}
  % Secao quaternaria (Subsubsection) Caixa baixa, italico
  \renewcommand*{\cftsubsubsectionfont}{\itshape}
  % Secao quinquenaria (Subsubsubsection) Caixa baixa
  \renewcommand*{\cftparagraphfont}{\normalsize}

  % tamanhos de fontes de chapter e part	
  \setlength{\beforechapskip}{0pt}
  \renewcommand{\ABNTEXchapterfontsize}{\normalsize}
  \renewcommand{\ABNTEXsectionfontsize}{\normalsize}
  \renewcommand{\ABNTEXsubsectionfontsize}{\normalsize}
  \renewcommand{\ABNTEXsubsubsubsectionfontsize}{\normalsize}
  
  \renewcommand{\chaptitlefont}{\ABNTEXchapterfont\bfseries\ABNTEXchapterfontsize}
  
  % tamanhos de fontes de section, subsection, subsubsection e subsubsubsection
  \setsecheadstyle{\ABNTEXsectionfont\ABNTEXsectionfontsize\bfseries\ABNTEXsectionupperifneeded}
  \setsubsecheadstyle{\ABNTEXsubsectionfont\ABNTEXsubsectionfontsize\bfseries\itshape\ABNTEXsubsectionupperifneeded}
  \setsubsubsecheadstyle{\ABNTEXsubsubsectionfont\ABNTEXsubsubsectionfontsize\itshape\ABNTEXsubsubsectionupperifneeded}
  \setsubsubsubsecheadstyle{\ABNTEXsubsubsubsectionfont\ABNTEXsubsubsubsectionfontsize\ABNTEXsubsubsubsectionupperifneeded}
 
  % impressao do numero do capitulo
  \renewcommand{\chapternamenum}{}
  
  % impressao do nome do capitulo
  \renewcommand{\printchaptername}{}
    
  % impressao do titulo do capitulo
  \def\printchaptertitle##1{%
  \setlength\afterchapskip{\lineskip}
  \ifthenelse{\boolean{abntex@innonumchapter}}{
        \vskip 0ex \centering\chaptitlefont\bfseries\ABNTEXchapterupperifneeded{##1}   
    }{% else
    
    
    \vskip 0ex \chaptitlefont\bfseries\ifthenelse{\boolean{abntex@apendiceousecao}}
        {\MakeTextUppercase{\appendixname} }
        {}\thechapter\ABNTEXchapterupperifneeded{ ##1}
    }  
  }

  % impressao do numero do capitulo     	
  \renewcommand{\printchapternum}{%
    \setboolean{abntex@innonumchapter}{false}%
  }
  \renewcommand{\afterchapternum}{}
  
  % impressao do capitulo nao numerado
  \renewcommand\printchapternonum{%
    \setboolean{abntex@innonumchapter}{true}%
  }
}
\chapterstyle{icmc}


%================================================================================
% Configuracoes diversas
%================================================================================

% informacoes do PDF
\hypersetup{
        unicode=true, % Codificacao dos caracteres especiais no Bookmark
		pdftitle={\@title}, 
		pdfauthor={\@author},
    	pdfsubject={\imprimirpreambulo},
	    pdfcreator={LaTeX with abnTeX2/ICMC-USP (v1.3.6)},
		pdfkeywords={\palavraschave}, 
		colorlinks={\colorlinks},   % colored links
    	linkcolor=blue,          	% color of internal links
    	citecolor=blue,        		% color of links to bibliography
    	filecolor=magenta,      	% color of file links
		urlcolor=blue,
		bookmarksdepth=4
}

% Define as cores basicas utilizadas no documento
\definecolor{blue}{RGB}{41,5,195}
\definecolor{white}{RGB}{255,255,255}
\definecolor{black}{RGB}{0,0,0}
\definecolor{blue-capa}{RGB}{16,62,93}
\definecolor{VerdeQUIIN}{HTML}{2EBF7C}

% Corrige warning gerado pelo uso do comando \uppercase
\ifthenelse{\boolean{ABNTEXsumario-abnt-6027-2012}}{%v
    \renewcommand{\bibsection}{%
        \chapter*{\bibname}
        \bibmark
        \ifnobibintoc\else
        \phantomsection
        \addcontentsline{toc}{chapter}{\texorpdfstring{\MakeTextUppercase{\bibname}}{\bibname}}
        \fi
        \prebibhook
    }
}{}

% Niveis de subsecoes
\setcounter{tocdepth}{4}
\setcounter{secnumdepth}{4}

% Ajusta o espacamento dos paragrafos do resumo
\setlength{\absparsep}{18pt}

% O tamanho do paragrafo e dado por:
\setlength{\parindent}{1.3cm}

% Controle do espacamento entre um paragrafo e outro:
\setlength{\parskip}{0.2cm}  % tente tambem \onelineskip

% Pasta padrao para as imagens
\graphicspath{{images/}}

% Nome do local do instituto
\local{Salvador -- BA}

% Define o programa de Pos-Graduacao padrao para o template
% \curso{CCMC}

% Indice remissivo
\makeindex


%================================================================================
% Configuracoes para definir idioma principal do documento
%================================================================================

\def\HyLang@DeclareLang#1#2#3{%
    \expandafter\HyLang@addto
        \csname extras#1\expandafter\endcsname
        \csname HyLang@#2\endcsname
    \begingroup
      \edef\x{\endgroup
        #3%
      }%
    \x
    \@namedef{HyLang@#1@done}{}%
  \begingroup
    \edef\x##1##2{%
      \noexpand\ifx##2\relax
        \errmessage{No definitions for language #2' found!}%
      \noexpand\fi
      \endgroup
      \noexpand\define@key{Hyp}{#1}[]{%
        \noexpand\@ifundefined{HyLang@#1@done}{%
          \noexpand\HyLang@addto{\noexpand##1}{\noexpand##2}%
          #3%
          \noexpand\@namedef{HyLang@#1@done}{}%
        }{}%
      }%
    }%
  \expandafter\x\csname extras#1\expandafter\endcsname
                \csname HyLang@#2\endcsname
}
% repeat the known language declarations
\HyLang@DeclareLang{english}{english}{}
\HyLang@DeclareLang{brazil}{portuges}{}
\HyLang@DeclareLang{spanish}{spanish}{}

\addto\extrasenglish{%
  \def\chapterautorefname{Chapter}%
}


%================================================================================
% Configuracoes ao iniciar documento
%================================================================================
\AtBeginDocument{

    % Altera o idioma principal caso o documento seja redigido em ingles
    \IfStrEq{\imprimiridioma}{EN}{
        \selectlanguage{english}
        \bibliographystyle{packages/abntexalfenglish}
    }{}
    
    % Centraliza o caption das tabelas do IBGE, conforme recomendacao da USP
    \renewcommand{\configurecaptions}{\captionstyle[singlelinecheck=on]{}}
    
    % suporte a alguns sequencias comuns do LaTeX, como -- para travessao
    \ifxetex
        \defaultfontfeatures{Mapping=tex-text}
    \else
        \ifluatex
            \defaultfontfeatures{Mapping=tex-text}
            \setmainfont[Ligatures=TeX, SmallCapsFont={* Caps}]{Latin Modern Roman} 
        \fi
    \fi
    
    \pretextual
    
    % Capa
    \ifthenelse{\boolean{opt-impressao}}{}{
        \imprimircapa
    }

    % Insere as Listas que forem setadas no documento
    % --- ADD THIS BLOCK ---
    % Logos e marca confidencial em todas as páginas
    \AddToShipoutPictureBG{%
      % Logo à esquerda (superior)
      \put(30, \LenToUnit{\paperheight - 60pt}){%
      \includegraphics[height=1.5cm]{packages/company_logo.pdf}%
      }%
      % Logo à direita (superior)
      \put(\LenToUnit{\paperwidth - 170pt}, \LenToUnit{\paperheight - 60pt}){%
      \includegraphics[height=1.4cm]{packages/logo_senai.png}%
      }%
      % URL no no rodapé interior esquerdo
      \put(30, 50){%
      \color{blue}\sffamily\fontsize{10}{12}\selectfont
      Avenida Orlando Gomes, 1845}%
      \put(30, 38){%
      \color{blue}\sffamily\fontsize{10}{12}\selectfont
      Salvador – Bahia – Brasil}%
      \put(30, 26){%
      \color{blue}\sffamily\fontsize{10}{12}\selectfont
      41650-010}%
      % Marca confidencial centralizada no rodapé
      \put(\LenToUnit{0.5\paperwidth -1.5cm/2}, 20){%
      \includegraphics[width=1.5cm]{packages/cimate-confidencial.png}%
      }%
      % URL no no rodapé interior direito
      \put(\LenToUnit{\paperwidth - 150pt}, 50){%
      \color{blue}\sffamily\fontsize{10}{12}\selectfont
      \href{https://www.senaicimatec.com.br/}{www.senaicimatec.com.br}%
      }% 
    }
    % --- END BLOCK ---
    %\AddToShipoutPictureBG{\includegraphics[height=\paperheight]{packages/fundo_texto_quiin.pdf}}
    \inseretabelaresumo
    \inserelistadefiguras
    \inserelistadequadros    
    \inserelistadealgoritmos
    \inserelistadecodigos
    \inserelistadetabelas
    \inserelistadesiglas
    \inserelistadesimbolos

	\pdfbookmark[0]{\contentsname}{toc}
    \tableofcontents*
    % \clearpage
    
    % Configuracao dos caracteres especiais utilizados no pacote <listings>
    \lstset{%
        frame=top,
        frame=bottom,
        breakatwhitespace=false,         
        breaklines=true,                 
        keepspaces=true,                 
        numbers=left,                    
        numbersep=5pt,                  
        showspaces=false,                
        showstringspaces=false,
        showtabs=false,                  
        tabsize=2,
        inputencoding=utf8,
        extendedchars=true,
        literate=%
        {é}{{\'{e}}}1
        {è}{{\`{e}}}1
        {ê}{{\^{e}}}1
        {ë}{{\¨{e}}}1
        {É}{{\'{E}}}1
        {Ê}{{\^{E}}}1
        {û}{{\^{u}}}1
        {ù}{{\`{u}}}1
        {â}{{\^{a}}}1
        {à}{{\`{a}}}1
        {á}{{\'{a}}}1
        {ã}{{\~{a}}}1
        {Á}{{\'{A}}}1
        {Â}{{\^{A}}}1
        {Ã}{{\~{A}}}1
        {ç}{{\c{c}}}1
        {Ç}{{\c{C}}}1
        {õ}{{\~{o}}}1
        {ó}{{\'{o}}}1
        {ô}{{\^{o}}}1
        {Õ}{{\~{O}}}1
        {Ó}{{\'{O}}}1
        {Ô}{{\^{O}}}1
        {î}{{\^{i}}}1
        {Î}{{\^{I}}}1
        {í}{{\'{i}}}1
        {Í}{{\~{Í}}}1
        {Ú}{{\'U}}1
        {ú}{{\'u}}1
        {Ü}{{\"U}}1
        {ü}{{\"u}}1
    }
    
    % Numeracao continua do elementos do presentes no documento
    \counterwithout{quadro}{chapter}
    \counterwithout{lstlisting}{chapter}
   
    \mainmatter

    % Retira espaco extra obsoleto entre as frases.
    \frenchspacing



}


\AtEndDocument{
    \imprimirassinatura
}

% ---
% Finaliza comandos com @ no nome
\makeatother
