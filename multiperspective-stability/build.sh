#!/usr/bin/env bash
# Build multiperspective-stability/paper.pdf from multiperspective-stability/paper.md.
#
# Requires: pandoc, xelatex (or lualatex). Unicode requires a
# Unicode-capable engine.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

ENGINE="${PDF_ENGINE:-xelatex}"
DRAFT_DATE="$(sed -n 's/^date: "\(.*\)"$/\1/p' paper.md | head -1)"

pandoc paper.md \
  --output paper.pdf \
  --pdf-engine="$ENGINE" \
  --bibliography references.bib \
  --citeproc \
  --variable=geometry:margin=1in \
  --variable=fontsize:11pt \
  --variable=mainfont:'Latin Modern Roman' \
  --variable=monofont:'Latin Modern Mono' \
  --variable=colorlinks:true \
  --variable=linkcolor:NavyBlue \
  --variable=urlcolor:NavyBlue \
  --variable=citecolor:NavyBlue \
  --toc \
  --toc-depth=2 \
  --metadata title='Compilers as Multiperspective Stability' \
  --metadata subtitle='A unified application model for systems programming, automatic verification, and knowledge-guided optimization' \
  --metadata author='Riley Rook' \
  --metadata date="$DRAFT_DATE"

echo "[multiperspective-stability] paper.pdf written"
