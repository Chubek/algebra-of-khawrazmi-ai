# Worker W1 report

Scope: refinement of ch01, ch03, ch04, ch05, ch06 and four new editorial
figures (`w1-*` ids only). No frozen figure (18 PNG crops, 18 redrawn `.tex`
files), no `\input{figures/...}` line, no existing `AKHRedrawnFigure` block,
no `AKHFigureRef` to an existing id, and none of the shared files listed in the
brief were edited.

## Files changed

Chapters:

- `chapters/ch01-intro-definition.tex` — no change. It already carries the
  `al-jabr`/`al-muqābala`/`jidhr`/`māl` glosses and one `AKHModern` block
  (`intro-definition-40-note`); no grammatical error was found that could be
  corrected without altering the translation.
- `chapters/ch03-multiplication-addsub.tex`
- `chapters/ch04-division-six-problems.tex`
- `chapters/ch05-misc-problems-1.tex`
- `chapters/ch06-misc-problems-2.tex`

Editorial records:

- `editorial/review-ch04.tsv` (one appended row)
- `editorial/w1-figure-rows.tsv` (new)
- `editorial/w1-report.md` (this file)

Figures added:

- `figures/w1-multiplication-square-sum.tex`
- `figures/w1-multiplication-difference.tex`
- `figures/w1-six-cases.tex`
- `figures/w1-ten-parts.tex`

## Prose refinements

All paragraph ids, source-page anchors, numbers, `\AKHUnclear` markers and the
rhetorical algebra are preserved; no translated sentence was added or removed.

- ch03: first-use glosses `roots (\AKHTranslit{jidhr})` (PDF 58) and
  `one hundred dirhams (\AKHTranslit{dirham})` (PDF 61).
- ch04: first-use gloss `one dirham (\AKHTranslit{dirham})` (PDF 76, problem 4).
- ch05: first-use gloss `twenty-one dirhams (\AKHTranslit{dirham})` (PDF 80).
- ch05: removed a stray full-stop set as its own paragraph after
  `\AKHSourcePage{83}{80}`; the stop now closes the sentence that breaks across
  that page boundary ("…one of the two parts of ten."). Page anchor and
  paragraph ids unchanged.
- ch06: first-use glosses `a square (\AKHTranslit{māl})` (problem 15) and
  `forty-four dirhams (\AKHTranslit{dirham})` (problem 17).
- ch04: new `\AKHUnclear{PDF 67--68, division of roots}` on
  `division-six-problems-64-03`. The sentence breaks across the page and
  resumes with an imperative ("the result / divide by four"); the object of the
  division is not stated, and dividing the doubled root by four (6/4) differs
  from dividing its square by four (36/4). Wording left as printed; logged in
  `editorial/review-ch04.tsv`.
- One new `AKHModern` block per chapter where a hard procedure had no modern
  restatement:
  - ch03 `multiplication-addsub-59-03`: \((10+x)(x-10)=x^{2}-100\).
  - ch04 `division-six-problems-65-root-quotient`:
    \(\sqrt9/\sqrt4=\sqrt{9/4}=\sqrt{2\tfrac14}=1\tfrac12\),
    \(\sqrt9\cdot\sqrt4=6\) (numbers 9, 4, 2¼, 1½, 6 from the adjoining prose).
  - ch05 `misc-problems-1-88-multiply-four`: \(4x^{2}=20\Rightarrow x^{2}=5\).
  - ch06 `misc-problems-2-092-one-third-quarter`:
    \(\tfrac13x\cdot\tfrac14x=x\Rightarrow x=12,\ x^{2}=144\).

## New figures

Every figure is an editorial redrawing, carries the phrase "Editorial diagram"
in its caption, sits next to a `\AKHFigureRef` in the prose, and uses only
lengths, labels and numbers already stated in the surrounding text. Each
`figures/w1-*.tex` holds one comment line and one `tikzpicture` using the
styles and colours of `figures/drawing-styles.tex`.

| id | PDF page | caption |
|---|---|---|
| `w1-multiplication-square-sum` | 61 | Editorial diagram: the four partial products of ten plus a thing multiplied by itself---100, ten things twice, and a square---set out as areas. |
| `w1-multiplication-difference` | 62 | Editorial diagram: the square of ten with a corner square on a thing removed, the area of one hundred dirhams less a square. |
| `w1-six-cases` | 73 | Editorial diagram: the six cases named by the six problems of this chapter, each with the problem that leads to it. |
| `w1-ten-parts` | 80 | Editorial diagram: ten divided into a thing and ten less a thing. |

Loci chosen, and why they differ from the brief:

- (a) ch03, PDF 61/62 instead of PDF 65. The multiplication area models are
  tied to the paragraphs that actually state the products
  `100 + twenty things + a square` (PDF 61) and `one hundred dirhams minus a
  square` (PDF 62). PDF 65 only announces a figure for the addition and
  subtraction of three-term expressions; such an addition of `100 + x² - 20x`
  and `50 + 10x - 2x²` has no area representation, so an area model placed
  there would illustrate something the prose does not construct. Two figures
  rather than one were used so that the additive and the subtractive product
  each get their own diagram.
- (b), (c) ch04 PDF 69–70: not done as separate figures. The two line-segment
  constructions described there are already redrawn in the frozen figures
  `division-addition-roots` (PDF 70) and `division-subtraction-roots` (PDF 71),
  with the same points A, B, J, D, H, (Ḥ), Z and the same measured segments.
  A parallel editorial redraw on the preceding page would duplicate them.
  In place of them, ch04 PDF 73 gets the six-case schematic, which is not
  otherwise illustrated. If the orchestrator wants the two line diagrams
  anyway, they can be added as `w1-division-addition-line` and
  `w1-division-subtraction-line` without touching the frozen files.
- (d) ch01 was left without a figure: that chapter names only the three
  two-term equalities, so a diagram of "the six canonical forms named in that
  chapter" would have supplied three forms the chapter does not name. The six
  forms are named in ch04's six problems, which is where the schematic was
  placed.

Note on the caption suffix: `AKHRedrawnFigure` appends "(Redrawn from source
PDF p. N.)" automatically. The suffix is the class's, not mine; for these
editorial diagrams it records the page they are keyed to. The class was not
edited.

## Checks

- `make check` in this copy: **PASS** (exit 0; manuscript and smoke test built,
  60 local packages loaded, no undefined references, no missing characters).
- Independently verified in the build log: the four `fig:w1-*` labels resolve,
  all four `\AKHFigureRef` references resolve, no overfull boxes, no "float too
  large".
- The 30 `AKH-UNRESOLVED` typeout lines in the main log are the pre-existing
  and newly logged `\AKHUnclear` markers; `make release` is expected to remain
  blocked until they are resolved. `make check` does not test for them.

## Unresolved

- ch04 `division-six-problems-64-03` / `65-01`: object of "divide by four"
  (logged, `needs-source-check`).
- The pre-existing open items in `editorial/review-ch03.tsv`,
  `review-ch04.tsv`, `review-ch05.tsv`, `review-ch06.tsv` are unchanged.
- Figure captions carry the class's "Redrawn from source PDF p. N." suffix
  although the drawings are editorial; wording inside the caption says
  "Editorial diagram".
