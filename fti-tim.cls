% =====================================================================
%  fti-tim.cls
%  Classe de document pour les thèses de doctorat et les mémoires de
%  maîtrise — Faculté de traduction et d'interprétation (FTI),
%  Département TIM, Université de Genève.
%
%  Basée sur scrbook (KOMA-Script). Moteur requis : XeLaTeX.
%
%  OPTIONS (valeur par défaut en premier) :
%    these   | memoire    type de document         (alias : thesis | master)
%    french  | english    langue principale        (alias : fr | en)
%    colour  | sober      couleurs FTI ou noir     (alias : color)
%  Toute autre option (11pt, oneside, BCOR=…, etc.) est transmise à scrbook.
%
%  Exemple :
%    \documentclass[memoire, english, sober]{fti-tim}
%
%  Surcharge sans modifier these.tex (ligne de commande) :
%    xelatex "\PassOptionsToClass{memoire,english}{fti-tim}\input{these}"
%
%  Conditionnels disponibles dans le document :
%    \IfThese{<thèse>}{<mémoire>}
%    \IfEnglish{<anglais>}{<français>}
%    \IfSober{<sobre>}{<couleur>}
%    \FTIlang{<texte français>}{<texte anglais>}
% =====================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{fti-tim}[2026/12/21 v1.0 These/memoire FTI-TIM (UNIGE)]

% ---------------------------------------------------------------------
%  Drapeaux
% ---------------------------------------------------------------------
\newif\ifFTI@these   \FTI@thesetrue
\newif\ifFTI@english \FTI@englishfalse
\newif\ifFTI@sober   \FTI@soberfalse

% Type de document
\DeclareOption{these}  {\FTI@thesetrue}
\DeclareOption{thesis} {\FTI@thesetrue}
\DeclareOption{memoire}{\FTI@thesefalse}
\DeclareOption{master} {\FTI@thesefalse}
% Langue principale
\DeclareOption{french} {\FTI@englishfalse}
\DeclareOption{fr}     {\FTI@englishfalse}
\DeclareOption{english}{\FTI@englishtrue}
\DeclareOption{en}     {\FTI@englishtrue}
% Couleurs
\DeclareOption{colour} {\FTI@soberfalse}
\DeclareOption{color}  {\FTI@soberfalse}
\DeclareOption{sober}  {\FTI@sobertrue}
% Le reste part à scrbook
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrbook}}
\ProcessOptions\relax

% ---------------------------------------------------------------------
%  Classe de base
% ---------------------------------------------------------------------
\LoadClass[
  11pt,
  a4paper,
  twoside,          % impression recto-verso
  openright,        % les chapitres commencent sur une page de droite
  chapterprefix=false,
]{scrbook}

% ---------------------------------------------------------------------
%  Conditionnels publics (utilisables dans les chapitres)
% ---------------------------------------------------------------------
\newcommand{\IfThese}[2]{\ifFTI@these #1\else #2\fi}
\newcommand{\IfEnglish}[2]{\ifFTI@english #1\else #2\fi}
\newcommand{\IfSober}[2]{\ifFTI@sober #1\else #2\fi}
% Chaîne localisée : \FTIlang{français}{anglais}
\newcommand{\FTIlang}[2]{\ifFTI@english #2\else #1\fi}

% ---------------------------------------------------------------------
%  Configuration (ORDRE IMPORTANT) :
%    1. preambule : géométrie, paquets de base, hyperref
%    2. polices   : fontspec + familles CJK/arabe (avant polyglossia)
%    3. langues   : polyglossia (après les polices)
%    4. biblio    : biblatex/biber
%    5. style-fti : couleurs de la charte, en-têtes, titres
% ---------------------------------------------------------------------
\input{config/preambule}
\input{config/polices}
\input{config/langues}
\input{config/biblio}
\input{config/style-fti}
% Les fichiers config/ utilisent \makeatletter … \makeatother, ce qui
% remet « @ » en caractère ordinaire : on le rétablit pour la suite.
\makeatletter

% ---------------------------------------------------------------------
%  Chaînes fixes localisées (page de titre, déclaration, bibliographie)
% ---------------------------------------------------------------------
\newcommand{\FTIuniversity}{\FTIlang{Université de Genève}{University of Geneva}}
\newcommand{\FTIfaculty}{\FTIlang{Faculté de traduction et d'interprétation}%
                                 {Faculty of Translation and Interpreting}}
\newcommand{\FTIdepartment}{\FTIlang{Département de traitement informatique multilingue (TIM)}%
                                    {Department of Translation Technology (TIM)}}
\newcommand{\FTIbibtitle}{\FTIlang{Bibliographie}{Bibliography}}

% ---------------------------------------------------------------------
%  Valeurs par défaut des métadonnées
%  Définies au \begin{document} avec \providecommand : celles données
%  dans these.tex (\newcommand) ont donc toujours priorité.
% ---------------------------------------------------------------------
\AtBeginDocument{%
  \providecommand{\ThesisTitle}{\FTIlang{Titre}{Title}}%
  \providecommand{\ThesisSubtitle}{}%
  \providecommand{\ThesisAuthor}{Prénom \textsc{Nom}}%
  \providecommand{\ThesisDegree}{%
    \ifFTI@these
      \FTIlang{docteur·e en traitement informatique multilingue}%
              {Doctor of Philosophy in Multilingual Information Processing}%
    \else
      \FTIlang{Master en technologies de la traduction et de la communication}%
              {Master of Arts in Communication and Translation Technology (MATECH)}%
    \fi}%
  \providecommand{\ThesisSupervisor}{}%
  \providecommand{\ThesisJury}{}%
  \providecommand{\ThesisPlace}{\FTIlang{Genève}{Geneva}}%
  \providecommand{\ThesisDate}{\the\year}%
  \providecommand{\ThesisLogo}{fti}%
  % Thèse uniquement (page de titre de la version soutenue) :
  \providecommand{\ThesisDefenseDate}{XX}%
  \providecommand{\ThesisNumber}{XX}%
}

\endinput
