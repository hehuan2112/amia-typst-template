# AMIA Typst Template

A Typst template for the **AMIA Annual Symposium** paper submission format.

## Features

- ✅ **Single-column** layout (US Letter, 1-inch margins)
- ✅ Times New Roman throughout (Title 14pt, Authors 12pt, Body 10pt)
- ✅ Vancouver-style **superscript** citations (`nlm-citation-sequence`)
- ✅ **No page numbers** (per AMIA requirement)
- ✅ Custom title block with superscripted author-institution mapping
- ✅ Abstract and keywords block
- ✅ Centered **References** heading
- ✅ Clean, simple usage via `#show: amia-symposium.with(...)`

## Preview

![Example output preview](example/example.pdf)

## Requirements

- [Typst](https://typst.app/) ≥ 0.12 (tested with 0.15.0)
- Times New Roman font (system font on macOS/Windows)

## Usage

### 1. Use as a project template

```bash
# Clone the repo
git clone https://github.com/hehuan2112/amia-typst-template.git
cd amia-typst-template

# Compile the example
typst compile --root . example/main.typ example/example.pdf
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

Write your paper:

```typst
#import "template/amia-symposium.typ": amia-symposium

#show: amia-symposium.with(
  title: "Your Paper Title",

  authors: (
    ("Author One, PhD", ("a",)),
    ("Author Two, MD", ("a", "b")),
  ),

  affiliations: (
    ("a", "Department, Institution, City, State"),
    ("b", "Department, Institution, City, State"),
  ),

  abstract: [
    Your 125–150 word abstract here.
  ],

  keywords: ("Keyword1", "Keyword2"),

  bib: bibliography("refs.bib", style: "nlm-citation-sequence"),
)

// Your paper content starts here
= Introduction
...
```

### 3. Compile

```bash
# Set --root to allow importing template/ from subdirectories
typst compile --root . main.typ paper.pdf
```

## Document Structure

| File | Description |
|------|-------------|
| `template/lib.typ` | Core styling — page setup, fonts, heading styles, helpers |
| `template/amia-symposium.typ` | Template function — compose title, abstract, body, references |
| `example/main.typ` | Example paper demonstrating usage |
| `example/refs.bib` | Example bibliography (BibTeX) |

## Submission Types Supported

The template is designed for **Papers** (5–10 pages) and **Student Papers**. For other submission types, adjust page length:

| Type | Pages |
|------|-------|
| Paper / Student Paper | 5–10 |
| Podium Abstract | 2 |
| Poster | 1 |
| Panel / Informatics Debate | 3 |
| Tutorial / Collaborative Workshop | 4 |

## AMIA Formatting Checklist

- [x] US Letter, 1-inch margins
- [x] Single column
- [x] Times New Roman, 10pt body text
- [x] Title: 14pt bold centered
- [x] Authors: 12pt bold centered with superscript affiliations
- [x] Abstract: 125–150 words
- [x] Section headings: bold
- [x] Subsection headings: bold italic
- [x] Vancouver-style superscript citations
- [x] References listed in order of appearance
- [x] No page numbers
- [x] PDF output

## License

MIT
