# House style for the English translation

This is the shared reference for every translator working on the English
edition. Read `AGENTS.md` and `AUTHORING.md` first; this file only adds the
conventions that must stay identical across chapters.

## Scope of this pass

The work covers the algebra proper of the Persian edition:
printed pages 35–200 (PDF pages 38–203 of `algebra-of-khawrazmi-fa.pdf`).
That is Khwārizmī's introduction and the chapters through the final
section of the Book of Legacies. The scope also includes the closing
colophon on printed page 200. The Persian translator's preface
(printed 7–32), the back matter, and the facsimiles are outside this scope.

The Persian volume is itself a translation of the Arabic. Translate the
Persian text as the primary source. Use F. A. Rosen's 1831 English version
(`algebra-of-khawrazmi-en.pdf`) only as a witness for technical wording,
numbers and units. Never copy Rosen's archaic prose. The Arabic original is
the back half of the Rosen scan (roughly PDF 230–352); consult it only when
the Persian is genuinely ambiguous.

## Voice and register

- Clear modern scholarly English. Plain syntax, present tense for the
  author's instructions ("You multiply…", "Take half the roots…").
- Keep the second-person didactic address of the source.
- Do not archaize, and do not flatten the text into modern textbook
  exposition. The rhetorical algebra stays rhetoric.
- Preserve the order of the argument, including repetitions characteristic of
  the source. Do not "improve" the logic.
- Resolve pronouns only when the referent is certain.

## Rhetorical algebra vs. modern notation

The translation body keeps the source's verbal algebra:

> A square and ten roots equal thirty-nine dirhams.

When a modern restatement genuinely helps the reader, put it in a separate
editorial block, never inline:

```tex
\begin{AKHModern}
  In modern notation this is
  \begin{AKHEquation}{roots-052-01}
    x^{2}+10x=39 .
  \end{AKHEquation}
\end{AKHModern}
```

Do not add a modern block to every problem. Use one where the source's own
worked procedure is hard to follow, or where the Persian edition already
prints modern notation in its footnotes.

## Terminology

Use these renderings consistently. On first use in a chapter, gloss the
Arabic/Persian term once with `\AKHTranslit{...}` or `\AKHTerm{...}{...}`.

| Source term | Rendering | Notes |
|---|---|---|
| جبر (*al-jabr*) | restoration | The operation of restoring a subtracted quantity by adding it to both sides. Keep the Arabic on first use. |
| مقابلة (*al-muqābala*) | balancing (reduction) | Cancelling like terms on the two sides / reducing to a normal form. |
| مال (*māl*) | square | Literally "wealth, property". In algebra it denotes \(x^{2}\). Use "square"; gloss *māl* once. |
| جذر (*jidhr*) | root | The unknown's root, \(x\). |
| عدد (*ʿadad*) | number | A known constant. |
| شيء (*shayʾ*) | thing | The unknown, \(x\), when the source reasons about "a thing". Rosen's "thing". |
| درهم (*dirham*) | dirham | Money of account. Keep as a unit; do not convert. |
| دینار (*dīnār*) | dinar | Keep as a unit. |
| قيراط (*qīrāṭ*) | qirat | Keep as a unit. |
| حبة (*ḥabba*) | habba | Keep as a unit. |
| وصية / وصايا (*waṣiyya/waṣāyā*) | legacy / legacies | Bequests. |
| عين (*ʿayn*) | property in kind / cash | In "باب عين و دين": property on hand versus debt. |
| دين (*dayn*) | debt | |
| مساحة (*misāḥa*) | mensuration | |
| معاملات (*muʿāmalāt*) | transactions | |
| تكملة (*takmila*) | supplement | |
| باب (*bāb*) | chapter | |
| فصل (*faṣl*) | section | |
| كتاب (*kitāb*) | book | |

- Translate "root of a square" naturally; do not turn every phrase into
  symbols.
- "Square" is both the geometric figure and \(x^{2}\). Disambiguate by
  context; the Persian does the same.
- Do not use "unknown", "variable" or "coefficient" in the translation body.
  Those belong in `AKHModern` or an editorial note.

## Transliteration

Use a consistent, diacritic-light scholarly transliteration for Arabic/Persian
terms: `al-jabr`, `al-muqābala`, `māl`, `jidhr`, `shayʾ`, `dirham`, `dīnār`,
`qīrāṭ`, `waṣiyya`, `misāḥa`. Use `\AKHTranslit{...}` for the italic term and
`\AKHSpellingPair{English}{translit}` when both are wanted.

## Numbers, fractions and units

- Reproduce the source's numbers exactly. Never round, never "correct" a
  number because it looks wrong. If a number conflicts with the arithmetic,
  mark it with `\AKHUnclear` and log it.
- The source writes fractions rhetorically ("a third", "three eighths") and
  sometimes with modern notation in the footnotes. Keep the prose form in the
  body.
- Keep money and measure units as written. Do not convert to modern units.
- Use `\AKHSqrt{...}`, `\AKHFrac{...}{...}` and the other helpers from
  `support/akh-algebra.sty` where the source itself displays an expression.

## LaTeX conventions

- One chapter per file, assigned by the orchestrator. Do not touch other
  chapters.
- Start every source page with `\AKHSourcePage{<pdf>}{<printed>}`.
- Start every translated paragraph with
  `\AKHParagraph{<chapter-id>-<printed>-<nn>}`. IDs are stable and must not
  depend on the English printed page.
- Use `\AKHTranslatorNote{...}` for the translator's own footnotes and
  `AKHEditorialNote`/`AKHModern` for editorial material.
- Rebuild genuine tables with `AKHTable` or `AKHLongTable`.
- Diagrams are scan crops, named `figures/w<NN>-pdf-<page>-fig-<k>.png`, and
  included with `\AKHSourceFigure{id}{file}{caption}{pdf-page}`. Record every
  original and redrawn label in `editorial/figure-labels.tsv` **only through a
  row you report to the orchestrator**; do not edit the shared file directly.
- Do not use `\AKHPersianText` or `AKHPersianBlock`: the `persian` class
  option is off in this pass. Transliterate instead.

## Uncertainty

- Never guess a missing word, letter, symbol, overline or number.
- Inline: `\AKHUnclear{pdf 52, lower diagram}{corner label}`.
- Log every instance in your own `editorial/review-chNN.tsv` with columns
  `pdf_page`, `region`, `reading`, `decision`, `status`. `status` is one of
  `open`, `resolved`, or `needs-source-check`.
- Do not delete or overwrite `editorial/review.tsv`; the orchestrator merges
  the fragments.

## Build rules

- Do not run `make`, `latexmk`, or anything that writes into `build/`.
  Twelve workers share this tree; the orchestrator runs the integration
  build.
- Do not edit the class, `support/`, the root `.ltx`, `editorial/pages.tsv`,
  `editorial/review.tsv`, or `editorial/figure-labels.tsv`.
- Private page renders and crops go under
  `/mnt/warble/tempdir/opencode/worker-<NN>/`.
