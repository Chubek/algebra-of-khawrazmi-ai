# Worker W2 report — Book of Legacies (ch09–ch13)

Scope: chapters `ch09-legacies-1`, `ch10-legacies-2`, `ch11-legacies-3`,
`ch12-legacies-4`, `ch13-legacies-continuation` in this private copy only.

## Files changed

Edited:
- `chapters/ch09-legacies-1.tex`
- `chapters/ch10-legacies-2.tex`
- `chapters/ch11-legacies-3.tex`
- `chapters/ch12-legacies-4.tex`
- `chapters/ch13-legacies-continuation.tex`
- `editorial/review-ch11.tsv` (one appended row; no existing row altered)

Created:
- `figures/w2-estate-third-and-sons.tex`
- `figures/w2-estate-240-legacies.tex`
- `figures/w2-estate-1603-legacies.tex`
- `figures/w2-supplement-estate-200.tex`
- `editorial/w2-figure-rows.tsv`
- `editorial/w2-report.md`

Not touched: the 18 existing PNG crops, the 18 existing redrawn figures, any
existing `AKHRedrawnFigure` block or `\input{figures/...}` line, any existing
`AKHFigureRef`, `editorial/figure-labels.tsv`, `editorial/pages.tsv`,
`editorial/review.tsv`, the root `.ltx`, the class, `support/`, `Makefile`,
other chapters, `frontmatter/`, `appendices/`, `tests/`.

## Prose refinements

No translated sentence was added, deleted, reordered or renumbered; every
number, `\AKHParagraph` id, `\AKHSourcePage` boundary and pre-existing
`\AKHUnclear` marker is preserved.

Grammar and wording:
- ch10, `legacies-2-132-03`: "but gives nothing to the other man … but gives
  nothing to the one entitled to two-fifths" → "and gives nothing …" (the
  doubled contrast against "conversely" was a plain conjunction error).
- ch10, `legacies-2-137-02`: "the share of another, hypothetical daughter" →
  "the share of another hypothetical daughter" (stray comma).
- ch12: indented the one unindented `AKHModern` block (161-02) to match the
  other four in the chapter, and removed a doubled blank line after
  `legacies-4-158-01`. No text change.

Terminology glosses (one per chapter at first use, per `house-style.md`):
- ch09: `legacy (\AKHTranslit{waṣiyya})` at `legacies-1-125-02`.
- ch10: `one-third (\AKHTranslit{thulth})` at `legacies-2-130-02`.
- ch11: `one third (\AKHTranslit{thulth})` at `legacies-3-143-02`.
- ch13: `a third (\AKHTranslit{thulth})` at `returns-marriage-173-01`.
- ch12 already glossed *māl*, *thulth*, *sahm* at `legacies-4-157-01`; left
  as is. No dīnār, qīrāṭ or ḥabba occurs in these five chapters.

Macro consistency:
- ch10 mixed `\frac` and `\AKHFrac` for the same displayed fractions in
  adjacent notes (131-01 vs 133-02, 134-01) and in the note table; every
  `\frac` was converted to `\AKHFrac`. ch11 was internally consistent on
  `\frac` but inconsistent with the edition's helper; converted as well.
  ch09's translator notes used bare ratios (`\(7/24\)`, `\(41/56\)`,
  `\(20+20(15/41)\)`); converted to `\AKHFrac`. The `\tfrac` inside existing
  `AKHModern` blocks in ch12 was left alone: it is the display style of that
  chapter's editorial equations.

Modern restatements added (one per chapter, none in ch12 which already has
five):
- ch09, `legacies-1-128-eq1`: `(41/56)E = 20s`, `E = (1120/41)s` for the
  problem of PDF 131–132 (numbers 8, 7, 41, 56, 20, 1120 all in the prose).
- ch10, `legacies-2-132-eq1`: `240 = 40+60+140`, `131 = 20+20+91`.
- ch11, `legacies-3-147-eq1`: `(2/7)·1603 = 458`, `458−188 = 270`,
  `270−99 = 171`.
- ch13, `returns-marriage-174-eq1`: `93⅓ − (2/3)x = 2x`, `x = (3/8)·93⅓ = 35`.

No modern notation was placed inline in translation prose.

## New figures

All four are editorial partition diagrams, drawn with the styles in
`figures/drawing-styles.tex`; each figure file contains one comment line and
one `tikzpicture`. Measured widths: 6.75, 6.75, 6.98, 6.76 cm.

1. `w2-estate-third-and-sons`, PDF 126 (printed 123), ch09 after
   `legacies-1-124-01`.
   Caption: "Editorial diagram (no source figure): the estate of the opening
   problem divided into the legatee's third and the two sons' shares of five
   dirhams each."
   Numbers drawn: 5 / 5 / 5; below the bar, "ten dirhams of property in kind
   and five dirhams obtained from the debt of ten". Referenced by
   `\AKHFigureRef` from an editorial note in the prose.

2. `w2-estate-240-legacies`, PDF 132 (printed 129), ch10 after
   `legacies-2-132-01`.
   Caption: "Editorial diagram (no source figure): the estate of two hundred
   and forty divided among the mother, the husband and the son, each share
   parted into the amount paid toward the two legacies and the amount
   retained."
   Numbers drawn: share sizes 40 / 60 / 140; paid toward the legacies
   20 / 20 / 91 (shaded, band height proportional to the fraction of the
   share paid); retained 20 / 40 / 49; total paid 131.

3. `w2-estate-1603-legacies`, PDF 151 (printed 148), ch11 after
   `legacies-3-148-01`.
   Caption: "Editorial diagram (no source figure): the estate of one thousand
   six hundred and three divided into the two sevenths from which the legacies
   are taken and the five sevenths belonging to the heirs, with the hundred and
   seventy-one that return to the heirs."
   Numbers drawn: 188 / 99 / 171 / 1145 in a single bar of 1603, brackets
   "two sevenths: 458" and "five sevenths: 1145", and the note
   "1145 + 171 = 1316, seven shares of 188".

4. `w2-supplement-estate-200`, PDF 170 (printed 167), ch12 after
   `legacies-4-167-01`.
   Caption: "Editorial diagram (no source figure): the estate of two hundred
   dirhams divided into the two supplements bequeathed and the remainder held
   in thirteen shares of eleven dirhams; the first supplement is a fifth of the
   estate less a daughter's share, the second a quarter of the estate less the
   mother's share."
   Numbers drawn: 29 / 28 / thirteen shares of eleven, with a three-line key.

No figures were added to ch13: the "Computation of Returns" problems entangle
the dower, the gift to the wife, the third she bequeaths and the half that
returns to the husband's heirs; the prose states only 100, 10, 90, 35 and the
fractions, so a proportional bar would misrepresent the circulation of the
same dirhams. The chapter instead received its modern equation.

## Build

`make check` in this copy: **passed** (exit 0). 87 pages; smoke test built;
60 `support/akh-*.sty` files loaded by the smoke test; no undefined or
multiply defined references; no `Overfull \hbox`; the four figure references
resolve to Figures 9.1, 10.1, 11.1, 12.1. Figure geometry was checked against
the rendered PDF (vector outlines and text boxes), not by eye.

`make release` is not expected to pass: the five chapters carry pre-existing
`\AKHUnclear` markers (the release target blocks on any of them).

## Unresolved

- ch10, `legacies-2-133-01`: the page opens "as I have explained: they amount
  to twelve", repeating the clause that closed `legacies-2-132-03` ("in the way
  I have explained to you"). It reads as dittography at the page break, but
  deleting translated words is outside this pass; left verbatim.
- ch11, PDF 149: "leaving a legacy of seven and six of the third" is not
  intelligible, and the following addition (twenty-six, making thirty-two)
  requires a legacy of six while the Persian note gives seven. Marked
  `\AKHUnclear` and logged in `editorial/review-ch11.tsv` (needs-source-check).
  Nothing was corrected.
- ch09, PDF 126 footnote fraction (pre-existing `\AKHUnclear`), the ch09
  brother/sister count (PDF 130) and the ch10 numbers 219320 / 964080 remain
  as logged by earlier passes; not revisited here.
- `AKHRedrawnFigure` appends "(Redrawn from source PDF p. N.)" to every
  caption. For an editorial diagram that provenance line can suggest a source
  figure. Each new caption is therefore prefixed "Editorial diagram (no source
  figure):"; changing the environment itself is out of bounds for a worker.
- The `\AKHFigureRef` sentences sit in short `AKHEditorialNote` blocks so that
  the translation prose stays untouched; the orchestrator may prefer to fold
  them into the captions.
