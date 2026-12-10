# Special Project report template — 05696704 Advanced Project

English report, Chapters 1–5 **at most 20 pages** (whole report about 25–30 pages).

## Use on Overleaf
1. Zip this folder, then Overleaf → New Project → Upload Project.
2. The default compiler (pdfLaTeX) works as is.
3. Overleaf's free plan allows **one collaborator per project**. For a group of 4–5, use GitHub with a local LaTeX install, or check whether the institute has an Overleaf licence.

## Use locally (VS Code / Antigravity)
1. Install TeX Live (Windows/Linux) or MacTeX (macOS).
2. Install the **LaTeX Workshop** extension (James-Yu.latex-workshop). The folder's `.vscode/` asks for it and sets it to build with `latexmk` on every save.
3. Open this folder, open `main.tex`, save. The PDF opens in a tab (`Ctrl/Cmd+Alt+V`).

Terminal: `latexmk -pdf main.tex`.

## Learn LaTeX
`latex-guide.tex` builds a 15-page guide: text, lists, equations, figures, tables, code, pseudocode, references and common errors, each with code and result.

## Files
| File | Edit |
|---|---|
| `main.tex` | Title, members, advisor, program |
| `chapters/ch1`–`ch5` | One file per chapter; each starts with its target length and what goes in it |
| `frontmatter/abstract.tex` | Write last |
| `appendices/a-ai-usage.tex` | **Required**: every use of AI tools |
| `appendices/b-contributions.tex` | **Required**: what each member did |
| `references.bib` | From Zotero or Google Scholar; every entry must be a real source |
| `specialproject.cls` | Layout; change it if you need to |
| `latex-guide.tex` | LaTeX guide (not part of the report) |
