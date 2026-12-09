import io, os, re, sys

# Chapter files whose final prose sentence continues in the named file.
# Recorded from the source-page review when the seam was checked against the
# Persian scan.
CONTINUATION_OF = {
    # PDF 187 ends "...debt of two hundred dirhams out of this. For the
    # heirs," and PDF 188 begins "there remain a hundred and sixty dirhams,
    # twice the legacy." The sentence genuinely spans the source page break
    # (see editorial/review-ch14.tsv); the wording is checked at the join and
    # the exception is recorded here so the check does not silently fail.
    'ch14-manumission.tex': 'ch14-manumission-continuation.tex',
}

# Files that are scaffolds or examples, not part of the assembled book.
SKIP = {'pilot.tex'}

fails = 0
for f in sorted(os.listdir('chapters')):
    if not f.endswith('.tex') or f in SKIP:
        continue
    path = os.path.join('chapters', f)
    lines = io.open(path, encoding='utf-8').read().splitlines()
    substantive = [ln for ln in lines
                   if ln.strip() and not ln.lstrip().startswith('%')]
    if not substantive:
        continue
    # Drop trailing figure blocks and source-page markers: the prose must
    # close before them.
    while substantive:
        joined = '\n'.join(substantive[-3:])
        if re.search(r'\\(begin|end)\{AKH(Redrawn)?Figure\}', joined) or \
           re.search(r'\\AKHSourcePage\{', substantive[-1]):
            substantive = substantive[:-1]
            continue
        break
    if not substantive:
        continue
    tail = ' '.join(ln.strip() for ln in substantive[-4:])
    for _ in range(6):
        new = re.sub(r'\\[A-Za-z]+\*?(?:\[[^\]]*\])?(?:\{[^{}]*\})*', ' ', tail)
        if new == tail:
            break
        tail = new
    tail = re.sub(r'[\}\{]', ' ', tail)
    if re.search(r'[.?!:;]\s*$', tail.strip()):
        continue
    if f in CONTINUATION_OF:
        print('note: %s ends mid-sentence by design; continues in %s'
              % (f, CONTINUATION_OF[f]))
        continue
    print('SEAM DEFECT: %s does not end with a closed sentence' % f)
    print('   tail after stripping LaTeX: ...' + tail[-160:])
    fails += 1

if fails:
    sys.exit(1)
print('seam check: all chapter files end with a closed sentence')