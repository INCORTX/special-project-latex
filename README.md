# Special Project Report template (LaTeX)

An English report template for a special project, senior project or small thesis: cover page, front matter,
five chapters, IEEE references and appendices. Free to use for any course or institution.

- **[example-report.pdf](example-report.pdf)** — what `main.tex` builds as it is (the placeholder text of every chapter).
  Rebuilt automatically by GitHub Actions on every push that changes a `.tex`, `.cls` or `.bib` file, together with the guide:
  run `git pull` before you push again.
- **[latex-guide.pdf](latex-guide.pdf)** — a 15-page LaTeX guide: text, lists, equations, figures, tables, code,
  pseudocode, references and common errors, each shown as code and result.

## Use on Overleaf
1. Code → Download ZIP, then Overleaf → New Project → Upload Project (or Import from GitHub).
2. The default compiler (pdfLaTeX) works as is.
3. Overleaf's free plan allows one collaborator per project. For a larger group, use Git with a local LaTeX install,
   or check whether your institution has an Overleaf licence.

## Use locally (VS Code)
1. Install TeX Live (Windows/Linux) or MacTeX (macOS).
2. Install the **LaTeX Workshop** extension (James-Yu.latex-workshop). The folder's `.vscode/` asks for it and sets it
   to build with `latexmk` on every save.
3. Open this folder, open `main.tex`, save. The PDF opens in a tab (`Ctrl/Cmd+Alt+V`).

Terminal: `latexmk -pdf main.tex`.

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
| `frontmatter/abstract.tex` | Write it last |
| `appendices/a-ai-usage.tex` | Every use of AI tools (recommended; keep it if your course or venue asks for it) |
| `appendices/b-contributions.tex` | What each author did (group projects; delete for a single author) |
| `references.bib` | From Zotero or Google Scholar; every entry must be a real source |
| `specialproject.cls` | Page layout |
| `latex-guide.tex` | Source of the LaTeX guide (not part of the report) |
