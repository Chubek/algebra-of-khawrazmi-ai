#!/bin/sh
# Check that every assembled chapter file ends with a closed sentence, so a
# translation split across a chapter or page seam cannot silently end in a
# dangling fragment. Deliberate cross-file continuations are listed below and
# reported, not failed. Scaffold files that are not part of the book are
# skipped. See editorial/review-ch14.tsv for the recorded ch14 seam.
set -eu
cd "$(dirname "$0")/.."
python3 tests/check-chapter-seams.py