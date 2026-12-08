# Chapter authoring API

Place one chapter per file under chapters/ and include the files from
algebra-of-khawrazmi.ltx. The samples below show syntax, not translated text.

## Source and editorial layers

~~~tex
\AKHChapter{roots-squares}{Roots and Squares}
\AKHSourcePage{52}{49} % PDF index, then the printed folio
\AKHParagraph{roots-052-01}
English prose goes here.\AKHTranslatorNote{Translator's note.}

\AKHUnclear{PDF 52, lower diagram}{verify the corner label}
\begin{AKHModern}
  Editorial notation goes here, outside the translation.
  \begin{AKHEquation}{completing-square}
    (x+1)^2=4
  \end{AKHEquation}
\end{AKHModern}
~~~

Give each paragraph, equation, figure and table a stable ID. IDs should not
depend on the eventual printed folio in the English edition. If you have to
resume the same original page in a second place, repeating \AKHSourcePage
keeps the first page anchor and updates the local source context.
Source-page markers are hidden by default. Use the `sourcepages` class
option to display them, or switch them locally with `\AKHSourcePagesOn`
and `\AKHSourcePagesOff`; neither setting disables anchors or source context.

## Figures and tables

~~~tex
\AKHSourceFigure{square-diagram}{figures/pdf-0052-fig-01.png}%
  {The figure caption translated into English.}{52}

\begin{AKHTable}{term-demo}{Table caption}{ll}
Term & Gloss\AKHTableHeadEnd
a & Sample entry \\
\end{AKHTable}

See \AKHFigureRef{square-diagram}, \AKHTableRef{term-demo},
and \AKHEqRef{completing-square}.
~~~

Use \begin{AKHLongTable}{id}{caption}{columns}{header rows} for tables that
span pages. Provide one header row in the fourth argument; do not include
the trailing row terminator. For a redraw, use
\begin{AKHRedrawnFigure}{id}{caption}{PDF page} ... \end{AKHRedrawnFigure}.
Keep original labels visible or map each one in editorial/figure-labels.tsv.
For Persian excerpts, add the persian class option and use
\AKHPersianText or the AKHPersianBlock environment.

## Checks

- make check builds the manuscript and a synthetic smoke test, confirming
  that all 60 local packages were loaded.
- make check-persian tests the optional bidirectional typesetting path.
- make release blocks logged placeholders, missing figure files and readings
  explicitly marked unclear. Before a release, also inspect editorial/
  review.tsv and the rendered manuscript. Only a source comparison can
  catch unmarked gaps or misread symbols.
