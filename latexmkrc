# Build with XeLaTeX (needed for Thai and for the fonts in fonts/). Overleaf and latexmk read this file,
# so "Recompile" on Overleaf and `latexmk main.tex` on a computer both use XeLaTeX.
$pdf_mode = 5;

# On GitHub Actions only: a fixed build date, so the same source gives byte-identical PDFs (no rebuild commit unless
# the content changed). It only sets the date stored in the PDF's properties; on your computer this does nothing.
$ENV{SOURCE_DATE_EPOCH} = '1767225600' if $ENV{GITHUB_ACTIONS};
