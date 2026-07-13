// ============================================================
// AMIA Annual Symposium — Template Core Library
// ============================================================
//   - US Letter, 1in margins, single column
//   - Times New Roman 10pt, single-spaced, justified
//   - Title: 14pt bold centered
//   - Authors: 12pt bold centered, comma-separated
//   - 12pt headings: bold / bold+italic / italic
//   - Vancouver-style superscript citations
//   - No page numbers
// ============================================================

// ---- Page Setup ----
#set page(
  paper: "us-letter",
  margin: (left: 1in, right: 1in, top: 1in, bottom: 1in),
  numbering: none,
  header: none,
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
  leading: 0.65em,
  first-line-indent: 0pt,
  spacing: 3pt,             // body text: 3pt after
)

// ---- Heading Defaults ----
#set heading(
  numbering: none,
  outlined: true,
)

// Level 1: section headings (e.g., Introduction, Methods) — 12pt bold
#show heading.where(level: 1): set text(size: 12pt, weight: "bold", style: "normal")
#show heading.where(level: 1): set par(leading: 0.65em, first-line-indent: 0pt, spacing: 3pt)

// Level 2: sub-section headings — 12pt bold + italic
#show heading.where(level: 2): set text(size: 12pt, weight: "bold", style: "italic")
#show heading.where(level: 2): set par(leading: 0.65em, first-line-indent: 0pt, spacing: 3pt)

// Level 3: sub-sub-section headings — 12pt italic
#show heading.where(level: 3): set text(size: 12pt, weight: "regular", style: "italic")
#show heading.where(level: 3): set par(leading: 0.65em, first-line-indent: 0pt, spacing: 3pt)

// ---- Figure / Table Caption Defaults ----
#set figure(placement: top)
#show figure.caption: set text(size: 9pt)
#show figure.caption: set par(leading: 0.5em, spacing: 0pt)

// ---- Table Defaults ----
#set table(stroke: 0.5pt + black)

// ---- Helper: Vancouver-style superscript citations ----
#show cite: super

// ---- Helper: Title Block ----
// Renders title, authors (comma-separated), and affiliations with 1,2,3 numbering.
#let title-block(title-text, authors, affiliations) = {
  set align(center)

  // --- Title: 14pt bold ---
  set text(size: 14pt, weight: "bold")
  title-text
  v(6pt)

  // --- Authors: 12pt bold, comma-separated ---
  set text(size: 12pt, weight: "bold")
  let author-entries = authors.map(((name, inst-idxs)) => {
    let sup-nums = inst-idxs.map(i => super(str(i)))
    [#name#sup-nums.join(",")]
  })
  author-entries.join(", ")
  v(4pt)

  // --- Affiliations: numbered 1, 2, 3 ---
  set text(size: 10pt, weight: "regular", style: "italic")
  let affil-entries = affiliations.enumerate().map(((i, text)) => {
    let num = super(str(i + 1))
    [#num #text]
  })
  affil-entries.join(linebreak())
  v(8pt)
}

// ---- Helper: Abstract Block ----
// "Abstract" heading (sentence case) then body text.
#let abstract-block(body) = {
  set align(left)
  set text(size: 10pt, weight: "bold")
  [Abstract. ]
  set text(size: 10pt, weight: "regular")
  body
  v(6pt)
}

// ---- Helper: Keywords ----
#let keywords-block(words) = {
  set align(left)
  set text(size: 10pt)
  let kw = words.join("; ")
  [*Keywords:* #kw]
  v(8pt)
}

// ---- Helper: References Heading ----
#let references-heading() = {
  set align(center)
  set text(size: 12pt, weight: "bold")
  [References]
  set align(left)
  v(0.3em)
}

// ---- Bibliography output style ----
// Suppress the auto "Bibliography" heading; 9pt text
#show bibliography: set heading(outlined: false)
#show bibliography: set par(first-line-indent: 0pt, spacing: 0pt)
#show bibliography: set text(size: 9pt)
