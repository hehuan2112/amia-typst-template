// ============================================================
// amia-symposium — Template Function
// ============================================================
// Usage:
//   #import "template/amia-symposium.typ": amia-symposium
//
//   #show: amia-symposium.with(
//     title: "Your Paper Title",
//     authors: (
//       ("John Doe", ("a",)),
//       ("Jane Smith", ("a", "b")),
//     ),
//     affiliations: (
//       ("a", "Department of Biomedical Informatics, University X, City, State"),
//       ("b", "Department of Computer Science, University Y, City, State"),
//     ),
//     abstract: [#lorem(80)],
//     keywords: ("NLP", "Clinical Informatics"),
//     bib: bibliography("refs.bib", style: "vancouver"),
//   )
// ============================================================

#import "lib.typ": title-block, abstract-block, keywords-block, references-heading

/// Create an AMIA Annual Symposium paper.
///
/// - title (string): The paper title.
/// - authors (array): Array of (name, affiliation-keys) pairs.
/// - affiliations (array): Array of (key, text) pairs.
/// - abstract (content): Abstract body.
/// - keywords (array): Array of keyword strings.
/// - bib (content): A bibliography() call for the references.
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
