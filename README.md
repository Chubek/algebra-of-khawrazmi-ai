# The Algebra of al-Khwārizmī

A working English translation in LuaLaTeX, based on the Persian edition
(`algebra-of-khawrazmi-fa.pdf`) and checked against Frederic Rosen's 1831
edition (`algebra-of-khawrazmi-en.pdf`).

## Build

Install a TeX Live distribution with LuaLaTeX, latexmk, and the LaTeX
recommended packages (including geometry, booktabs, fancyhdr, microtype,
hyperref, Babel, fontspec, unicode-math, and the Libertinus Serif and
Libertinus Math fonts). The manuscript also uses TikZ (PGF) for
redrawn diagrams and `algpseudocode` (algorithmicx) for the procedures appendix.
GNU Make or a compatible make is required. `make check` also needs
`pdftotext` from Poppler to verify source-page marker visibility.
For optional Persian quotations also install Amiri or Noto Naskh Arabic.

Run from the root of this directory:

    make
    make check
    texlua build.lua check
    make check-persian       # optional font/bidi smoke test

Open build/algebra-of-khawrazmi.pdf. For a direct latexmk invocation use
latexmk -norc -r .latexmk -lualatex algebra-of-khawrazmi.ltx. The explicit
-r matters because the file was requested as .latexmk, rather than one of
latexmk's automatically loaded rc filenames. build.lua is a small standalone
texlua front end to the Makefile, not an l3build configuration.

The main .ltx is the book's root and includes the front matter, chapters,
appendices and reference list. The class defaults to a print layout; use
the reading option for one-sided reading. The proof option shows editorial
tracking IDs; final hides those proof aids. Source-page markers are hidden
by default, even in proof mode. Add the `sourcepages` class option to show
them, or use `\AKHSourcePagesOn` and `\AKHSourcePagesOff` in the document.
Source references and anchors remain available when markers are hidden.
`make release` blocks logged, unresolved source issues. It does not certify
the translation. Pass `persian` on the class to enable right-to-left
source excerpts.

## Translate

1. Use `editorial/pages.tsv` to locate source pages. Check OCR against the
   page images in batches of two or three pages.
2. Keep translated prose in `chapters/` in the reading order set by
   `algebra-of-khawrazmi.ltx`. Keep modern restatements in `AKHModern`.
3. Put cropped source figures in figures/. Track every original and redrawn
   label in editorial/figure-labels.tsv. Do not silently modernize the
   apparatus, diagrams or numbers.
4. Inspect the built PDF beside the scan, record uncertain readings in
   editorial/review.tsv, and only then remove the appropriate placeholder.

`AUTHORING.md` is the quick reference for chapter authors.
`support/PACKAGES.tsv` lists all 60 local packages and their purposes.
support/akh-packages.tex is the internal package loader. Commands and
environments beginning with AKH are the edition's authoring API.
