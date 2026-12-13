# Special Project Report template (LaTeX)

A report template, in English or Thai, for a special project, senior project or small thesis: cover page, front matter,
five chapters, IEEE references and appendices. Free to use for any course or institution.

- **[example-report.pdf](example-report.pdf)** — what `main.tex` builds as it is (the placeholder text of every chapter).
  After changing the template, rebuild all three with `./build-pdfs.sh` and commit them with the change.
- **[example-report-th.pdf](example-report-th.pdf)** — the same report in Thai, built from `main-th.tex` and `th/` (chapter for chapter the same as the English one).
- **[latex-guide.pdf](latex-guide.pdf)** — a LaTeX guide: writing in Thai, text, text size, lists, equations, picture formats (use vector), charts from Python, TikZ diagrams, tables, code,
  pseudocode, references, getting and cleaning BibTeX entries, and common errors, each shown as code and result.

## Language and font
The template builds with **XeLaTeX**. The file `latexmkrc` makes Overleaf and `latexmk` use it, so there is nothing to set.

| First line of `main.tex` | Language | Font |
|---|---|---|
| `\documentclass{specialproject}` | English | Times (TeX Gyre Termes) |
| `\documentclass[thai]{specialproject}` | Thai: Thai cover, headings, captions and references (บทที่, สารบัญ, รูปที่, ตารางที่, บรรณานุกรม) | TH Sarabun New from `fonts/` |

Another font, after `\documentclass` in `main.tex`:
- a font in `fonts/` (four files `Name-Regular.ttf`, `-Bold`, `-Italic`, `-BoldItalic`): `\reportfont{Name}`, or `\reportfont[Scale=1.4]{Name}` to enlarge a small Thai font;
- a font installed on your computer: `\setmainfont{Cambria}` (Overleaf has its own font list).

Text size: 12pt unless you change it. `\documentclass[11pt]{specialproject}` (10pt, 11pt or 12pt; combines with
`thai`, e.g. `[thai,11pt]`), or any size with `\fontsizeto{13pt}` after `\documentclass`. TH Sarabun New is drawn
small, so the `thai` option enlarges it 1.4 times (about 16–17pt); change that with `\reportfont[Scale=1.3]{THSarabunNew}`.

`fonts/` holds TH Sarabun New under the GPL (see `fonts/README.md`); add only fonts whose licence lets you share them.

## Use on Overleaf
1. Code → Download ZIP, then Overleaf → New Project → Upload Project (or Import from GitHub).
2. Press Recompile. `latexmkrc` makes Overleaf use XeLaTeX; keep that file in the project.
3. Overleaf's free plan allows one collaborator per project. For a larger group, use Git with a local LaTeX install,
   or check whether your institution has an Overleaf licence.

## Use locally (VS Code)
1. Install TeX Live (Windows/Linux) or MacTeX (macOS).
2. Install the **LaTeX Workshop** extension (James-Yu.latex-workshop). The folder's `.vscode/` asks for it and sets it
   to build with `latexmk` on every save.
3. Open this folder, open `main.tex`, save. The PDF opens in a tab (`Ctrl/Cmd+Alt+V`).

Terminal: `latexmk main.tex` (XeLaTeX, from `latexmkrc`).

## Fill in
In `main.tex`: `\projecttitle`, one `\addauthor{Name}{ID}` per author, `\advisor`, `\faculty`, `\university`,
`\academicyear`, and optionally:
- `\course{…}` — the cover then reads "A Special Project Report Submitted in Partial Fulfillment of the Requirements for the Course …"
- `\statement{…}` — your own cover wording instead (any text; `\\` breaks the line), e.g. a senior project or degree statement
- `\program{…}` — a program line above the faculty

## Files
| File | What |
|---|---|
| `main.tex` | Title page details; `\input`s every part below |
| `chapters/ch1`–`ch5` | One file per chapter; each starts with a suggested length and what goes in it (the suggestions add up to about 20 pages — follow your course's limit) |
| `frontmatter/abstract.tex`, `th/frontmatter/abstract.tex` | English and Thai abstracts with keywords (`abstracten`, `abstractth`); both reports print both. Write them last |
| `appendices/a-ai-usage.tex` | Every use of AI tools (recommended; keep it if your course or venue asks for it) |
| `appendices/b-contributions.tex` | What each author did (group projects; delete for a single author) |
| `references.bib` | From Zotero or Google Scholar; every entry must be a real source |
| `specialproject.cls` | Page layout |
| `main-th.tex`, `th/` | The same report in Thai: every chapter, figure, table and label matches `main.tex` |
| `latexmkrc` | Makes Overleaf and latexmk build with XeLaTeX |
| `build-pdfs.sh` | Rebuilds the three PDFs in this folder |
| `fonts/` | TH Sarabun New and its licence |
| `figures/` | Put your figures here (PDF for charts and diagrams). `make-example-chart.py` shows a matplotlib chart saved as vector PDF |
| `latex-guide.tex` | Source of the LaTeX guide (not part of the report) |
