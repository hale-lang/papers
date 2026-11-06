#!/usr/bin/env bash
# Build interface-blindness/paper.pdf from interface-blindness/paper.md.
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
  --toc-depth=1 \
  --metadata title='The Interface Cannot See the Substrate' \
  --metadata author='Riley Rook' \
  --metadata date="$DRAFT_DATE"

echo "[interface-blindness] paper.pdf written"
