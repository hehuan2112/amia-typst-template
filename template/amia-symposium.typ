// ============================================================
// amia-symposium — Template Function
// ============================================================
// Usage:
//   #import "template/amia-symposium.typ": amia-symposium
//
//   #show: amia-symposium.with(
//     title: "Your Paper Title",
//     authors: (
//       ("John Doe", (1,)),
//       ("Jane Smith", (1, 2)),
//     ),
//     affiliations: (
//       "Dept of Biomedical Informatics, University X, City, State",
//       "Dept of Computer Science, University Y, City, State",
//     ),
//     abstract: [#lorem(80)],
//     keywords: ("NLP", "Clinical Informatics"),
//     bib: bibliography("refs.bib", style: "nlm-citation-sequence"),
//   )
// ============================================================

#import "lib.typ": title-block, abstract-block, keywords-block, references-heading

#let amia-symposium(
  title: "Title",
  authors: (),
  affiliations: (),
  abstract: [],
  keywords: (),
  bib: none,
  body,
) = {
  // ---- Title Block ----
  title-block(title, authors, affiliations)

  // ---- Abstract ----
  abstract-block(abstract)

  // ---- Keywords ----
  keywords-block(keywords)

  // ---- Main Body ----
  body

  // ---- References ----
  if bib != none {
    references-heading()
    bib
  }
}
