#!/usr/bin/env bash
# Build PDFs for all seven papers from Markdown source.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for paper in convergence framework residue-ledger prime-torus interface-blindness hale/multiperspective-stability hale/semantic-compression; do
  echo "[build] $paper/"
  "$SCRIPT_DIR/$paper/build.sh"
done

echo "[build] done"
