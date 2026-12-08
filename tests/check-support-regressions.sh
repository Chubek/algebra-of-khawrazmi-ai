#!/bin/sh
set -eu
root=$(pwd)
out="$root/build/support-regression"
mkdir -p "$out"
cd "$out"
export TEXINPUTS="$root:$root/support:${TEXINPUTS-}"
modes="normal worker2"
if [ "${AKH_TEST_PERSIAN-0}" = 1 ]; then
  modes="$modes persian"
fi
for mode in $modes; do
  case "$mode" in
    normal) input="$root/tests/support-worker1.tex" ;;
    persian) input="\\PassOptionsToClass{persian}{algebra-of-khawrazmi}\\input{$root/tests/support-worker1.tex}" ;;
    worker2) input="$root/tests/support-worker2.tex" ;;
  esac
  for run in 1 2; do
    lualatex -no-shell-escape -interaction=nonstopmode -halt-on-error \
      -jobname="$mode" "$input" > "$mode-run.log"
  done
  ! grep -Eq 'LaTeX Warning: (There were undefined|Reference .* undefined|Label .* multiply defined)|Missing character:' "$mode.log"
done
grep -q 'AKH-WORKER1: all regression assertions passed' normal.log
if [ "${AKH_TEST_PERSIAN-0}" = 1 ]; then
  grep -q 'AKH-WORKER1: all regression assertions passed' persian.log
fi
grep -q 'AKH-WORKER2: all regression assertions passed' worker2.log
first=$(sed -n 's/.*newlabel{term:support-test-first}{{}{[^}]*}{[^}]*}{\([^}]*\)}.*/\1/p' worker2.aux)
second=$(sed -n 's/.*newlabel{term:support-test-second}{{}{[^}]*}{[^}]*}{\([^}]*\)}.*/\1/p' worker2.aux)
test -n "$first" && test -n "$second" && test "$first" != "$second"
