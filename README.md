# AMIA Typst Template

A Typst template for the **AMIA Annual Symposium** paper submission format.

## Features

- **Single-column** layout (US Letter, 1-inch margins), Times New Roman throughout
- Title 14pt bold, authors 12pt bold on one line with superscript affiliation markers
- All headings **10pt** (bold / bold+italic / italic), same size as body
- **Superscript** citations (no brackets, comma-separated) via AMA/NLM style
- **9pt** figure/table captions with a bold `Figure N.` / `Table N.` prefix
- Numbered equations, centered **References** heading, no page numbers
- Simple usage via `#show: amia-symposium.with(...)`

## Installation

Install Typst first (any one of the following):

```bash
# macOS (Homebrew)
brew install typst

# Windows (winget)
winget install --id Typst.Typst

# Cross-platform (Cargo)
cargo install --locked typst-cli
```

Alternatively, use the online editor at [typst.app](https://typst.app/) — no install needed.

### Recommended: VS Code setup

For live preview while you edit, install two VS Code extensions:

- **Tinymist Typst** — language support, on-save compilation, and a live preview
  (open the command palette and run *Typst Preview*).
- **vscode-pdf** — view the compiled `main.pdf` side-by-side and see it refresh
  as you type.

## Preview

The compiled example is at [`example/main.pdf`](example/main.pdf).

## Usage

### 1. Compile the example

```bash
git clone https://github.com/hehuan2112/amia-typst-template.git
cd amia-typst-template

# --root . lets example/main.typ import the template/ folder
typst compile --root . example/main.typ example/main.pdf
```

### 2. Use in your own project

Copy the `template/` directory into your project:

```
your-paper/
├── main.typ
├── refs.bib
└── template/
    ├── lib.typ
    └── amia-symposium.typ
```

Then write your paper:

```typst
#import "template/amia-symposium.typ": amia-symposium

#show: amia-symposium.with(
  title: "Your Paper Title",
  authors: (
    ("Author One, PhD", (1,)),
    ("Author Two, MD", (1, 2)),
  ),
  affiliations: (
    "Department, Institution, City, State",
    "Department, Institution, City, State",
  ),
  abstract: [ Your 125–150 word abstract here. ],
  keywords: ("Keyword1", "Keyword2"),
  bib: bibliography("refs.bib", style: "american-medical-association"),
)

= Introduction
Your paper content starts here.
```

Compile with `typst compile --root . main.typ paper.pdf`.

## Writing content

### Figures and tables

```typst
#figure(
  image("fig1.png", width: 100%),
  caption: [Your caption.],
) <fig-flow>
```

Reference it in text with `@fig-flow` (renders "Figure 1"). Use `table(...)`
instead of `image(...)` for tables. Both float to the top of the page.

### Equations

Inline math goes between single dollar signs; display equations between spaced
dollar signs and are numbered `(1)`, `(2)`, … automatically:

```typst
The $F_1$ score combines precision $P$ and recall $R$, see @eq-f1.

$ F_1 = 2 dot (P dot R) / (P + R) $ <eq-f1>
```

Reference an equation with `@eq-f1` (renders "Equation 1").

## Document Structure

| File | Description |
|------|-------------|
| `template/lib.typ` | Core styling — page setup, fonts, headings, captions, equations, helpers |
| `template/amia-symposium.typ` | Template function — composes title, abstract, body, references |
| `example/main.typ` | Example paper demonstrating usage |
| `example/refs.bib` | Example bibliography (BibTeX) |

## Submission Types

Designed for **Papers** (5–10 pages) and **Student Papers**. Adjust length for
other types: Podium Abstract (2), Poster (1), Panel (3), Tutorial (4).

## License

MIT
