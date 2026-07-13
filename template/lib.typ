// ============================================================
// AMIA Annual Symposium — Template Core Library
// ============================================================
// Implements the AMIA submission format:
//   - US Letter, 1in margins, single column
//   - Times New Roman 10pt, single-spaced, justified
//   - Title: 14pt bold centered
//   - Authors: 12pt bold centered
//   - Vancouver-style superscript citations
//   - No page numbers
// ============================================================

// ---- Page Setup ----
#set page(
  paper: "us-letter",
  margin: (left: 1in, right: 1in, top: 1in, bottom: 1in),
  numbering: none,          // no page numbers
  header: none,             // no running header
)

// ---- Global Text Defaults ----
#set text(
  font: "Times New Roman",
  size: 10pt,
  lang: "en",
)

// ---- Paragraph Defaults ----
#set par(
  justify: true,
  leading: 0.65em,         // single-spaced feel
  first-line-indent: 0pt,  // no indent per AMIA style (block paragraphs)
)

// ---- Heading Defaults ----
// Level 1: section headings (e.g., Introduction, Methods)
#set heading(
  level: 1,
  numbering: none,           // AMIA uses unnumbered headings
  outlined: true,
)
#show heading.where(level: 1): set text(
  size: 11pt,
  weight: "bold",
  style: "normal",
)
#show heading.where(level: 1): set par(
  leading: 1.2em,
  first-line-indent: 0pt,
)
#show heading.where(level: 1): block(above: 1.5em, below: 0.5em)

// Level 2: subsection headings
#show heading.where(level: 2): set text(
  size: 10pt,
  weight: "bold",
  style: "italic",
)
#show heading.where(level: 2): set par(
  leading: 1.0em,
  first-line-indent: 0pt,
)
#show heading.where(level: 2): block(above: 1.0em, below: 0.3em)

// ---- Figure Defaults ----
#set figure(
  placement: top,
  caption: none,  // we style captions manually
)
#set table(
  stroke: 0.5pt + black,
)

// ---- Bibliography Defaults ----
// AMIA uses Vancouver style; we rely on a .csl file or built-in style.
// The user calls `#bibliography()` in their document body.

// ---- Helper: Vancouver-style superscript citations ----
// Render citation numbers as superscript (AMIA preferred format)
#show cite: super

// ---- Helper: Title Block ----
// Renders the title, authors, and affiliations per AMIA format.
#let title-block(title-text, authors, affiliations) = {
  set align(center)

  // --- Title: 14pt bold ---
  set text(size: 14pt, weight: "bold")
  block(title-text)

  // --- Authors: 12pt bold ---
  set text(size: 12pt, weight: "bold")
  let author-entries = authors.map(((name, inst-keys)) => {
    let sup-keys = inst-keys.map(k => super(text(size: 0.7em, k)))
    [#name #sup-keys.join(", ")]
  })
  v(4pt)
  block(author-entries.join(linebreak()))

  // --- Affiliations ---
  set text(size: 10pt, weight: "regular", style: "italic")
  v(2pt)
  let affil-entries = affiliations.enumerate().map(((i, (key, value))) => {
    [ #super(text(size: 0.7em, key)) #value ]
  })
  block(affil-entries.join(linebreak()))
  v(6pt)
}

// ---- Helper: Abstract Block ----
// AMIA requires 125–150 word abstract.
#let abstract-block(body) = {
  set align(left)
  set text(size: 10pt, weight: "regular")
  set par(leading: 0.65em, first-line-indent: 0pt)
  [*ABSTRACT.* ]
  body
  v(6pt)
}

// ---- Helper: Keywords ----
#let keywords-block(words) = {
  set align(left)
  set text(size: 10pt)
  let kw = words.join("; ")
  [*Keywords:* #kw]
  v(6pt)
}

// ---- Helper: References Heading ----
// AMIA requires a centered "References" heading at the end.
#let references-heading() = {
  set align(center)
  set text(size: 11pt, weight: "bold")
  block([References])
  set align(left)
  v(0.3em)
}

// ---- Bibliography output style ----
// Ensure numbered list for references (Vancouver style)
// Suppress the automatically added "Bibliography" heading
#show bibliography: set heading(outlined: false)
#show bibliography: set par(first-line-indent: 0pt)
#show bibliography: set text(size: 9pt)
