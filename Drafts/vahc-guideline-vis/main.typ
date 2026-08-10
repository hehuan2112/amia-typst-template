// VAHC guideline visualization poster extended-abstract draft
// Compile from the repository root:
// typst compile --root . drafts/vahc-guideline-vis/main.typ drafts/vahc-guideline-vis/main.pdf

#import "../../template/amia-symposium.typ": amia-symposium

#show: amia-symposium.with(
  title: "Making Living Clinical Practice Guidelines Interactive: An Agent-Based Visual Analytics Tool for Decision Pathway Exploration",

  // Initially copied from drafts/vahc-chatvis/main.typ. Confirm order, degrees,
  // contributions, and any additional ASCO guideline/panel authors before submission.
  authors: (
    ("Syed Arsalan Ahmed Naqvi, MD", (1,)),
    ("Muhammad Ali Khan, MD", (1,)),
    ("Umar Afzal, MD", (1,)),
    ("Fouad Nahhat, MD", (1,)),
    ("R. Bryan Rumble, MSc", (2,)),
    ("Thomas K. Oliver, BA", (2,)),
    ("Jeremy L. Warner, MD, MS", (3,)),
    ("Irbaz Bin Riaz, MD, PhD", (1,)),
    ("Huan He, PhD", (1,)),
  ),

  author-breaks: (3,6,),

  affiliations: (
    "Division of Hematology/Oncology, Mayo Clinic Arizona, Phoenix, AZ",
    "American Society of Clinical Oncology, Alexandria, VA",
    "Warren Alpert Medical School, Brown University, Providence, RI",
  ),

  // No abstract block is shown for this submission.
  abstract: none,

  keywords: (
    "Clinical Practice Guidelines",
    "Visual Analytics",
    "Human--AI Interaction",
    "Clinical Decision Support",
    "Prostate Cancer",
  ),

  bib: bibliography("refs.bib", style: "american-medical-association"),
)

= Introduction

Living guidelines address areas in which evidence and recommended care evolve rapidly, yet their clinical algorithms are commonly distributed as static figures. This mismatch is consequential for metastatic castration-resistant prostate cancer (mCRPC), where pathways depend on prior therapy, genomic findings, symptoms, and disease distribution. The ASCO guideline includes multiple treatment classes and acknowledges that evidence for optimal sequencing remains limited #cite(<garje2025mcrpc>).

A static tree provides an overview, but dense branching obscures which attributes led to visible options, why alternatives were excluded, what information is missing, and what changed after an update. Computer-interpretable guideline research established formal representations and patient-specific execution #cite(<peleg2013cig>) and demonstrated data-driven path highlighting #cite(<buchtela2004presentation>). We revisit this problem as visual analytics for a living oncology guideline with an inspectable agent layer.

Our prototype separates clinical logic, visual rendering, and interaction. It supports navigation and review of published recommendations rather than replacing clinical judgment or creating a new recommendation model.

#figure(
  image("fig1-algorithm-vis.png", width: 100%),
  placement: none,
  caption: [Interactive visualization of the ASCO mCRPC treatment algorithm. A conversational agent interprets the described case while the shared interface exposes selected prior treatment, biomarker status, special situations, connected treatment options, and source-linked details. The highlighted state remains visible and editable for clinical review.],
) <fig-system>

= Methods and System Design

We translated the algorithm into a typed directed graph. Nodes distinguish patient state, decision condition, treatment option, recommendation, and evidence; edges distinguish eligibility, exclusion, sequencing, and alternatives. Stable identifiers link elements to recommendation text. Automated checks identify unreachable nodes, invalid references, and paths without an explicit outcome. This representation separates content from layout and supports version comparison.

The pipeline transforms the graph into reusable Typst components and resolution-independent PDF/SVG views (@fig-system). Typst specifies typography, color, node appearance, legends, and page composition under version control; a graph layout stage determines placement. Typst provides reproducible output, while the application layer provides interaction.

The interface applies progressive disclosure. Users can enter or revise case variables, highlight the resulting path, expand alternatives, and inspect inclusion or exclusion reasons. Recommendations retain a visible source and version. The design uses selection, filtering, and details on demand #cite(<heer2012interactive>).

An agent maps a case description to explicit graph variables and requests actions through a constrained tool layer. The interface applies the actions, highlights the path, and displays missing or uncertain variables. Inferred values remain editable. The agent navigates published logic rather than silently producing a recommendation, supporting correction and explanation #cite(<amershi2019guidelines>).

= Preliminary Results

We used prototype walkthroughs with guideline panel members to obtain formative feedback. Reviewers explored representative patient descriptions and inspected pathways, options, and explanations. They reported that the prototype conveyed basic pathway information and that focused highlighting helped them follow a case through the graph.

The walkthroughs also exposed a central problem: real decisions do not always behave like a tree. Multiple options may remain valid, prior treatments create distant dependencies, and incomplete information may prevent a single path. Reviewers emphasized deeper integration with realistic clinical scenarios. This early evaluation does not establish improvements in accuracy, efficiency, or outcomes.

// #pagebreak()

= Discussion and Future Work

We treat a living guideline as a versioned knowledge artifact and an interactive visual object. A typed clinical graph is separated from reproducible Typst rendering and interaction. Agent reasoning appears as visible state--selected conditions, highlighted edges, unresolved variables, and alternatives--rather than being hidden inside a response.

Next, independent clinical review and regression tests will assess graph correctness across versions. Scenario-based testing will compare interactive and static algorithms using pathway accuracy, time, workload, missing-information detection, and correction of agent errors. We will also measure the effort and error rate of implementing a living update. Future work will address multi-path recommendations, uncertainty, contraindications, patient preferences, temporal history, and version differences. Clinical use requires governance, provenance, security, and further validation.

