# Modèle de thèse / mémoire — FTI / Département TIM (Université de Genève)

Modèle LaTeX de **thèse de doctorat** et de **mémoire de maîtrise** pour
la Faculté de traduction et
d'interprétation (FTI), Département de traitement informatique
multilingue (TIM), Université de Genève.

[![Open in Overleaf](https://img.shields.io/badge/Open%20in-Overleaf-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?engine=xelatex&snip_uri=https://github.com/drvenabili/tim-template/releases/latest/download/These-UNIGE-FTI.zip)

> Le bouton **Open in Overleaf** importe le modèle dans un nouveau projet
> nommé **« These-UNIGE-FTI »** et règle d'emblée le compilateur sur
> **XeLaTeX** (paramètre `engine=xelatex`). Si jamais Overleaf revenait à
> pdfLaTeX, réglez-le manuellement : *Menu → Settings → Compiler →
> XeLaTeX*.
>
> Le bouton pointe vers l'archive `These-UNIGE-FTI.zip` de la **dernière
> release** GitHub. Il ne fonctionnera donc qu'après la publication d'une
> première release — voir la section
> [« Publier une nouvelle version »](#publier-une-nouvelle-version-release-github)
> (un clic depuis l'onglet Actions). Tant qu'aucune release n'existe,
> utilisez l'archive de la branche :
> `…/docs?engine=xelatex&snip_uri=https://github.com/drvenabili/tim-template/archive/refs/heads/main.zip`
> (le projet s'appellera alors « main » ; renommez-le en un clic dans
> Overleaf via *Menu → Rename*).


- **Moteur : XeLaTeX** (Unicode natif, `fontspec`, `polyglossia`).
- **Classe `fti-tim`** avec options : thèse ou mémoire, français ou
  anglais, couleur ou sobre (voir [Options de la classe](#options-de-la-classe)).
- **Multilingue** : français ou anglais (langue principale) + arabe, russe, chinois,
  japonais, grec et tigrinya pré-configurés, avec exemples.
- **Polices 100 % libres** (Noto). Aucune police propriétaire.
- **Bibliographie** : `biblatex` + `biber`, style **APA 7** (auteur-date).
- **Identité visuelle** : couleurs de la charte graphique UNIGE, logo
  institutionnel, accent aux couleurs de la FTI.

## Options de la classe

Le document maître `these.tex` commence par :

```latex
\documentclass{fti-tim}                       % thèse, français, couleur
\documentclass[memoire, english, sober]{fti-tim}
```

| Option | Alternative | Effet |
|--------|-------------|-------|
| `these` (défaut) | `memoire` | Mentions de la page de titre, de la page de dos et de la déclaration (« la présente thèse » / « le présent mémoire »), grade par défaut, bloc soutenance + n° de thèse (thèse uniquement). |
| `french` (défaut) | `english` | Langue principale (polyglossia), textes fixes (page de titre, déclaration, « Bibliographie »), langue de la bibliographie (biblatex). |
| `colour` (défaut) | `sober` | `sober` : couleur d'accent noire (titres, filets, en-têtes, pagination, code). Le logo n'est pas modifié. |

Toute autre option (`oneside`, `12pt`, `BCOR=…`) est transmise à `scrbook`.
Les alias `thesis`/`master`, `fr`/`en` et `color` sont aussi acceptés.

Dans vos chapitres, vous pouvez utiliser `\IfThese{…}{…}`,
`\IfEnglish{…}{…}`, `\IfSober{…}{…}` et `\FTIlang{texte fr}{texte en}`.

Pour compiler une variante sans modifier `these.tex` :

```bash
latexmk -usepretex='\PassOptionsToClass{memoire,english}{fti-tim}' these
```

### Thèse : soutenance et numéro (imprimatur)

Pour une **thèse**, la page de titre affiche sous le jury :

> Défendue à Genève le 23 janvier 2026
> Thèse n° 62

(en anglais : « Defended in Geneva on January 23, 2026 » / « Thesis No. 62 »).
Ces valeurs se renseignent **après la soutenance** dans `these.tex` ; elles
valent `XX` tant qu'elles ne sont pas connues :

```latex
\newcommand{\ThesisDefenseDate}{23 janvier 2026}
\newcommand{\ThesisNumber}{62}   % numéro communiqué par la Faculté
```

Pour un **mémoire**, ce bloc n'est pas affiché.

## Compilation

Le document se compile avec **XeLaTeX** (surtout pas pdfLaTeX), suivi de
**biber** pour la bibliographie :

```bash
xelatex these
biber   these
xelatex these
xelatex these
```

Ou, si `latexmk` est installé (il lit le fichier `latexmkrc` fourni) :

```bash
latexmk these        # compile tout (XeLaTeX + biber)
latexmk -c           # nettoie les fichiers auxiliaires
```

### Sur Overleaf (recommandé)

1. Importez ce dépôt (ou téléversez les fichiers).
2. Dans *Menu → Settings*, réglez **Compiler : XeLaTeX**.
3. Compilez. Les polices Noto (latines, CJK, arabe) sont **déjà
   installées** sur Overleaf : rien d'autre à faire.

## Polices

Le corps du texte utilise **Noto Serif** (couvre le latin, le cyrillique
et le grec) ; les titres, **Noto Sans** (substitut libre de la police
institutionnelle *TheSans*, qui est propriétaire) ; le code, **Noto Sans
Mono**. Les écritures non latines utilisent :

| Écriture | Police |
|----------|--------|
| Arabe    | Noto Naskh Arabic |
| Chinois  | Noto Serif CJK SC |
| Japonais | Noto Serif CJK JP |
| Tigrinya (guèze) | Noto Serif Ethiopic |
| Grec / Cyrillique | Noto Serif |

### Cas particulier : systèmes à « polices variables »


**Ce problème n'existe pas sur Overleaf** ni sur la plupart des
installations TeX Live, où les versions statiques sont présentes. En compilant localement, si vous rencontrez:

```
xdvipdfmx:fatal: Invalid font
```

Lancez :

```bash
bash scripts/get-fonts.sh
```

Ce script dépose des versions **statiques** des polices dans
`ressources/polices/` :


## Publier une nouvelle version (release GitHub)

Le bouton **Open in Overleaf** pointe vers l'archive `These-UNIGE-FTI.zip`
de la **dernière release**. Pour créer/mettre à jour cette archive en un
clic :

1. Onglet **Actions** du dépôt GitHub.
2. Workflow **« Release Overleaf zip »** → bouton **« Run workflow »**.
3. Saisir le **tag** (ex. `v1.1`), éventuellement un titre et des notes,
   puis **Run workflow**.

Le workflow (`.github/workflows/release-zip.yml`) construit l'archive
(en excluant `.git`, les polices lourdes et les artefacts LaTeX), crée le
tag et la release, puis y attache `These-UNIGE-FTI.zip`. Le bouton
*Open in Overleaf* utilise alors automatiquement cette nouvelle version.

> Le workflow échoue volontairement si le tag existe déjà (pour ne pas
> écraser une release). Choisissez un nouveau numéro de version.

## Structure du projet

```
these.tex                 Document maître (options, métadonnées, \input)
fti-tim.cls               Classe : options, chargement de config/, textes localisés
config/
  preambule.tex           Géométrie, paquets, hyperref
  polices.tex             fontspec : latin, CJK, arabe (+ repli statique)
  langues.tex             polyglossia : français/anglais + langues secondaires
  style-fti.tex           Couleurs charte UNIGE, en-têtes, titres
  biblio.tex              biblatex + biber (APA 7, repli auteur-date)
couverture/
  page-titre.tex          Page de titre au style FTI
  logo-fti.tex            Reconstruction LaTeX du logo FTI (secours)
  declaration.tex         Déclaration d'originalité du travail
corps/
  00-prise-en-main.tex    Mode d'emploi du modèle (à supprimer dans votre document)
  00-remerciements.tex
  00-resume.tex           Résumé (fr) + abstract (en)
  01-introduction.tex
  02-exemples-multilingues.tex   Démonstration multi-écritures
  99-conclusion.tex
annexes/
  A-annexe.tex
biblio/
  references.bib          Références (dont travaux du Département TIM)
ressources/
  logo-unige.pdf          Logo institutionnel (vectoriel)
  logo-unige.svg          Source SVG du logo
  logo-unige-gris.pdf     Logo UNIGE gris/noir (base du logo FTI de secours)
  logo-unige-gris.svg     Source SVG du logo gris/noir
  logo-fti.png            Logo de la FTI (français, recolorisé à la charte)
  polices/                Polices statiques locales (non versionnées)
scripts/
  get-fonts.sh            Récupère des polices statiques (voir ci-dessus)
```

## Style bibliographique

La FTI **n'impose pas un style unique**. L'*Aide-mémoire à l'intention
des étudiants préparant un mémoire de maîtrise en traduction ou en
technologies de la traduction et de la communication* (MA traduction /
MATECH) précise que « les citations et références suivent les consignes
de votre unité ou de votre jury » et que la présentation formelle est
fixée « par votre directeur ou directrice de mémoire ». Le format
attendu est de type **auteur-date**.

Ce modèle utilise par défaut **APA 7** (via `biblatex-apa`), qui est la
norme de référence à l'échelle de l'UNIGE et convient bien au Département
TIM. Le style se règle dans `config/biblio.tex` :

- **APA 7** (défaut) : nécessite `biblatex-apa`, présent sur Overleaf et
  dans une installation TeX Live complète.
- **Repli automatique** : si `biblatex-apa` est absent, le modèle bascule
  sur le style natif `authoryear` (auteur-date lui aussi) ; le document
  compile alors partout.
- Pour **forcer** `authoryear` (p. ex. en cas d'erreur
  `usenarrator undefined` due à un `biblatex` et un `biblatex-apa`
  désynchronisés sur certaines distributions Linux), commentez la ligne
  `\thesisapatrue` dans `config/biblio.tex`.

Vérifiez auprès de votre directeur/directrice de mémoire le style
réellement attendu et adaptez `config/biblio.tex` en conséquence.

## Personnalisation

- **Métadonnées** (titre, auteur, jury, date…) : en haut de `these.tex`.
- **Type, langue, couleurs** : options de la classe (voir plus haut).
- **Couleur d'accent** : avec l'option `colour`, la macro `accent` vaut la
  couleur de la FTI (`ftiOrange`, Pantone 152C) ; remplacez-la par
  `unigeRouge` (Pantone 214C) dans `config/style-fti.tex` pour un rendu
  institutionnel plus neutre. L'option `sober` la passe en noir.
- **Écritures** : les commandes `\ar{}`, `\ru{}`, `\zh{}`, `\ja{}`,
  `\gr{}`, `\ti{}` insèrent un fragment court ; pour un passage long, utilisez les
  environnements `\begin{Arabic}…\end{Arabic}`, `\begin{russian}…`, etc.
  (voir `corps/02-exemples-multilingues.tex`). Le tigrinya n'a pas
  d'environnement : polyglossia ne le gère pas, `\ti{}` se contente
  d'appliquer la police Noto Serif Ethiopic (sans césure spécifique).

  > **Arabe (droite à gauche).** L'arabe est géré par `polyglossia`
  > (paquet `bidi`), ce qui assure un **véritable rendu RTL** : un gros
  > paragraphe arabe est justifié et aligné à droite, avec un ordre des
  > lignes et une césure corrects. Utilisez `\ar{…}` pour un fragment
  > court et l'environnement `\begin{Arabic}…\end{Arabic}` (avec une
  > **majuscule**, pour éviter le conflit avec la commande `\arabic`) pour
  > un paragraphe entier.
  >
  > **Compatibilité TeX Live 2026 / Overleaf.** Le noyau LaTeX 2026 a
  > retiré la « fake math » autour des tableaux ; `bidi` provoque alors une
  > erreur `\UseMathForPositioningText` dès qu'un tableau contient (ou
  > côtoie) de l'arabe. Le modèle intègre le correctif recommandé (un shim
  > `\providecommand\UseMathForPositioningText{\m@th}` dans
  > `config/preambule.tex`) : les tableaux et l'arabe fonctionnent
  > ensemble, sur Overleaf comme en local. Réf. :
  > <https://www.overleaf.com/blog/tex-live-2026-is-now-available>

## Écritures dans la bibliographie

Pour qu'un titre ou un auteur en écriture arabe ou chinoise s'affiche
correctement dans la bibliographie (qui utilise la police latine par
défaut), encapsulez le champ concerné avec `\ar{}` ou `\zh{}` dans le
fichier `.bib`. Voir les entrées `aljahiz` et `luxun1932` de
`biblio/references.bib` comme modèles.

## Couleurs de la charte UNIGE

D'après la charte graphique du Service de communication
(<https://www.unige.ch/communication/publier/charte/couleurs>) :

| Élément | Pantone | Hex |
|---------|---------|-----|
| Rouge institutionnel UNIGE | 214C | `#CF0063` |
| Gris du sceau | — | `#A3A3A3` |
| Faculté de traduction et d'interprétation (FTI) | 152C | `#FF5C00` |

## Logo

Le logo de la page de titre se choisit dans `these.tex` :

```latex
\newcommand{\ThesisLogo}{fti}    % logo de la FTI (défaut)
% \newcommand{\ThesisLogo}{unige} % logo de l'Université de Genève
```

- **`fti`** : `ressources/logo-fti.png`, **toujours en français** (même
  avec l'option `english`). Si ce fichier est absent, le modèle affiche une
  reconstruction LaTeX du logo (`couverture/logo-fti.tex`, basée sur
  `ressources/logo-unige-gris.pdf`) et le signale dans le journal de
  compilation. Avec ce logo, la ligne « Faculté de traduction et
  d'interprétation » sous le logo est omise (elle figure déjà dedans).
- **`unige`** : `ressources/logo-unige.pdf` (converti depuis le SVG de
  Wikimedia Commons, « File:Uni GE logo.svg »).

Pour une conformité stricte à la charte, remplacez ces fichiers par les
versions officielles fournies par le Service de communication de l'UNIGE.

## Contribuer

Les contributions sont les bienvenues : correction d'une coquille,
amélioration de la mise en page, nouvelle langue, mise à jour aux
consignes de la Faculté, etc.

1. **Parlez-en d'abord à Simon**
   (<simon.hengchen@unige.ch>), surtout pour un changement important
   (options de la classe, page de titre, style bibliographique). On
   vérifie ainsi que la modification correspond aux usages de la FTI et
   du Département TIM avant que vous y passiez du temps.
2. **Proposez vos modifications par une *pull request*** sur
   [GitHub](https://github.com/unige-fti/tim-template) : créez une
   branche, faites vos changements, puis ouvrez la PR en décrivant ce qui
   change et pourquoi.
3. **Vérifiez que le modèle compile** avant d'ouvrir la PR, au moins dans
   la configuration par défaut et, si possible, avec
   `latexmk -usepretex='\PassOptionsToClass{memoire,english}{fti-tim}' these`.
   Si votre modification touche le README ou le chapitre « Prise en
   main », mettez-les à jour.

Pour signaler un problème sans proposer de correctif, ouvrez une
*issue* sur GitHub ou écrivez directement à Simon.
