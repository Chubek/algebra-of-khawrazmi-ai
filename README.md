# The Algebra of al-Khwārizmī · translation kit

A LuaLaTeX scaffold for producing an English edition from the Persian scan.
No source scan, volume-length OCR, or completed translation is bundled.

## Build

Install a TeX Live distribution with LuaLaTeX, latexmk, and the LaTeX
recommended packages (including geometry, booktabs, fancyhdr, microtype,
hyperref, Babel and fontspec). The manuscript also uses TikZ (PGF) for
redrawn diagrams and `algpseudocode` (algorithmicx) for the procedures appendix.
GNU Make or a compatible make is required.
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
the reading option for one-sided reading. The proof option shows source
page breaks and editorial tracking IDs; final hides those proof aids.
make release checks for logged, unresolved source issues and intentionally
fails on this kit's untranslated pilot scaffold. It does not certify the
translation. Pass persian on the class to enable right-to-left source excerpts.

## Translate

1. Start with PDF pages 52–54 (printed 49–51), the checked pilot in
   editorial/pages.tsv. Give OpenCode OCR text plus page images, not text alone.
2. Enter prose in chapters/pilot.tex and add more .tex files, in reading order,
   to algebra-of-khawrazmi.ltx. Keep modern restatements in AKHModern.
3. Put cropped source figures in figures/. Track every original and redrawn
   label in editorial/figure-labels.tsv. Do not silently modernize the
   apparatus, diagrams or numbers.
4. Inspect the built PDF beside the scan, record uncertain readings in
   editorial/review.tsv, and only then remove the appropriate placeholder.

AUTHORING.md is the quick reference for chapter authors.\nsupport/PACKAGES.tsv lists all 60 local packages and their purposes.
support/akh-packages.tex is the internal package loader. Commands and
environments beginning with AKH are the edition's authoring API.
