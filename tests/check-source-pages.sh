#!/bin/sh
set -eu

out=build/source-page-test
mkdir -p "$out"
export TEXINPUTS=".:./support:${TEXINPUTS-}"
for mode in default enabled; do
  if [ "$mode" = enabled ]; then
    input='\def\ShowSourcePages{1}\input{tests/source-pages.tex}'
  else
    input=tests/source-pages.tex
  fi
  for run in 1 2; do
    lualatex -interaction=nonstopmode -halt-on-error \
      -output-directory="$out" -jobname="$mode" "$input" > "$out/$mode-run.log"
  done
  pdftotext -layout "$out/$mode.pdf" "$out/$mode.txt"
  grep -q 'source PDF p. 987' "$out/$mode.txt"
  grep -q 'source PDF p. 988' "$out/$mode.txt"
  test "$(grep -c 'newlabel{src:pdf-987}' "$out/$mode.aux")" -eq 1
  test "$(grep -c 'newlabel{src:pdf-988}' "$out/$mode.aux")" -eq 1
  ! grep -Eq 'LaTeX Warning: (There were undefined|Reference .* undefined|Label .* multiply defined)|Missing character:' "$out/$mode.log"
done
! grep -q 'PDF 987 / print 654' "$out/default.txt"
grep -q 'PDF 988 / print 655' "$out/default.txt"
grep -q 'PDF 987 / print 654' "$out/enabled.txt"
! grep -q 'PDF 988 / print 655' "$out/enabled.txt"
