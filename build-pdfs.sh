#!/bin/sh
# Rebuild the three PDFs kept in the repository, after you change the template:
#   example-report.pdf (main.tex), example-report-th.pdf (main-th.tex), latex-guide.pdf
# Needs TeX Live / MacTeX. latexmkrc makes latexmk use XeLaTeX. Then commit the PDFs with your change.
set -e
cd "$(dirname "$0")"
for f in main main-th latex-guide; do
  latexmk -interaction=nonstopmode -halt-on-error -silent "$f.tex"
done
mv main.pdf example-report.pdf
mv main-th.pdf example-report-th.pdf
latexmk -c main.tex main-th.tex latex-guide.tex >/dev/null 2>&1 || true
rm -f main.xdv main-th.xdv latex-guide.xdv
echo "Built example-report.pdf, example-report-th.pdf and latex-guide.pdf"
