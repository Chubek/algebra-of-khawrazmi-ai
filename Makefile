.POSIX:

LATEXMK = latexmk
MAIN = algebra-of-khawrazmi.ltx
COMMON = -norc -r .latexmk -lualatex -interaction=nonstopmode -halt-on-error -file-line-error

all: pdf

pdf:
	$(LATEXMK) $(COMMON) "$(MAIN)"

check: pdf
	@test "$$(find support -maxdepth 1 -type f -name '*.sty' | wc -l)" -eq 60
	$(LATEXMK) $(COMMON) -jobname=akh-smoke tests/smoke.tex
	@awk '/^INPUT .*support\/akh-.*\.sty$$/ && !seen[$$0]++{n++} END{if(n!=60)exit 1}' build/akh-smoke.fls
	@! grep -Eq 'LaTeX Warning: (There were undefined|Hyper reference .* undefined|Reference .* undefined|Citation .* undefined|Label .* multiply defined)|Missing character:' build/akh-smoke.log
	sh tests/check-source-pages.sh
	sh tests/check-chapter-seams.sh
	sh tests/check-support-regressions.sh

check-persian:
	$(LATEXMK) $(COMMON) -jobname=akh-persian tests/persian.tex
	@! grep -q 'Missing character:' build/akh-persian.log
	AKH_TEST_PERSIAN=1 sh tests/check-support-regressions.sh

release: check
	@if grep -q 'AKH-UNRESOLVED:' build/algebra-of-khawrazmi.log; then \
	  printf '%s\n' 'Release blocked: resolve the logged source gaps and remove scaffolding.' >&2; \
	  exit 1; \
	fi

clean:
	$(LATEXMK) -norc -r .latexmk -C "$(MAIN)"
	$(LATEXMK) -norc -r .latexmk -C -jobname=akh-smoke tests/smoke.tex
	$(LATEXMK) -norc -r .latexmk -C -jobname=akh-persian tests/persian.tex

.PHONY: all pdf check check-persian release clean
