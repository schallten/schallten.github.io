#!/usr/bin/env bash
# Rebuild resume.pdf from resume.typ (Typst: https://typst.app).
set -euo pipefail
cd "$(dirname "$0")"

command -v typst >/dev/null || { echo "missing: typst"; exit 1; }
typst compile resume.typ
echo "resume.pdf: $(pdfinfo resume.pdf | awk '/^Pages:/{print $2}') page(s)"
