#!/bin/sh
# Rebuild the site pages from their Markdown sources (*.Rmd) with pandoc.
# Usage: ./build.sh
set -e
cd "$(dirname "$0")"

for page in index ProsAIc; do
  pandoc "$page.Rmd" \
    --from markdown --to html5 \
    --template _template.html \
    --section-divs --shift-heading-level-by=1 \
    --output "$page.html"
  echo "built $page.html"
done
