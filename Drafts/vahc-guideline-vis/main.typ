// VAHC guideline visualization poster extended-abstract draft
// Compile from the repository root:
// typst compile --root . drafts/vahc-guideline-vis/main.typ drafts/vahc-guideline-vis/main.pdf

#import "../../template/amia-symposium.typ": amia-symposium
#import "@preview/wrap-it:0.1.1": wrap-content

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
    "Division of Hematology and Oncology, Mayo Clinic Arizona, Phoenix, AZ",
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

Our team developed ASCO's first living guideline in prostate cancer and the first in any genitourinary cancer: systemic therapy for metastatic castration-resistant prostate cancer (mCRPC) #cite(<garje2025mcrpc>)#cite(<taplin2026mcrpc>). During the development and ongoing update of this guideline, panelists must repeatedly review how each clinical question is translated into treatment decisions and determine whether the decision logic remains coherent as new evidence is incorporated.

However, conventional static diagrams do not adequately support this review. Treatment recommendations can depend on many combinations of prior therapies, biomarkers, disease characteristics, and special clinical circumstances. As the number of possible combinations grows, a single static figure cannot clearly represent the range of valid choices or make the decision process behind a recommendation easy to follow. The same limitation affects the guideline's clinical use: physicians must manually trace an individual patient's information through a dense diagram, making it difficult to apply the guideline step by step during decision making.

To address these challenges, we are developing an interactive, agent-based visual analytics system that turns the guideline algorithms into an inspectable decision pathway. Panelists can examine how combinations of clinical factors map to recommendations as the guideline evolves, while physicians can enter a patient description and move step by step through the applicable branches and treatment options. In addition, a conversational agent helps translate questions and case descriptions into explicit interface actions, with the resulting pathway remaining visible and editable for review. The system supports guideline development and clinical navigation without generating new recommendations or replacing expert judgment.

#linebreak()

#figure(
  image("fig1-algorithm-vis.png", width: 100%),
  placement: none,
  caption: [Interactive visualization of the ASCO mCRPC treatment algorithm. A conversational agent interprets the described case while the shared interface exposes selected prior treatment, biomarker status, special situations, connected treatment options, and source-linked details. The highlighted state remains visible and editable for clinical review.],
) <fig-system>

#pagebreak()

#let architecture-figure = [
  #figure(
    image("fig2.png", width: 100%),
    placement: none,
    caption: [Three-layer system architecture. Grounded in the algorithm graph and guideline text, the Guideline Agent returns actions that select or focus nodes, control the visualization camera, and open the complete decision path for the current patient profile.],
  ) <fig-architecture>
]

#wrap-content(
  architecture-figure,
  align: top + right,
  columns: (1.35fr, 1fr),
  column-gutter: 12pt,
)[
  = Methods

  To identify user needs and understand the complexity of the guideline review process, we began with a formative user study with guideline panelists. We discussed how panelists reviewed the clinical algorithm during guideline development and updates, and identified the functions needed to support this work. Because the underlying algorithm contains many interdependent clinical decisions, we then worked with the panelists to examine its structure and created mockups that explored alternative visual and interaction designs. Based on the feedback on the mockups, we designed an interactive graph-based visualization (@fig-system).

  *System Architecture:* The system uses the three-layer architecture shown in @fig-architecture. The interactive visualization layer contains the Chat Interface, graph-based visualization, and an agent action schema for selecting or focusing nodes, controlling the visualization camera, and opening a complete decision path. The coding agent-based backend contains the Guideline Agent, System Prompts, predefined tools, and the Coding Agent SDK. The data and knowledge layer supplies the structured algorithm graph and mCRPC guideline text that ground these actions.

  *Visualization Design:* The interface uses a three-column layout: the left column provides conversational chat and related controls, the center presents the guideline algorithm as an interactive graph-based diagram, and the right displays details about the selected node. In the central graph, nodes represent key decision components, including prior treatments, biomarker tests, special clinical circumstances, and treatment options. Directed links encode dependencies between decisions. Light-gray links represent relationships that have not been activated because the corresponding conditions may not be satisfied, whereas blue dotted links show the active decision process produced by the user's selections. Together, these visual encodings distinguish the selected pathway from the remaining possibilities without removing the broader decision context.

  *Interaction Design:* The interface supports two layers of interaction. First, users can directly select nodes and navigate the graph. Selecting a node automatically reveals the available options associated with that decision and displays details about the selected node in the right-hand panel. Second, when a user submits a question through the Chat Interface, the Guideline Agent can operate the same interface to present the result. It can select or focus relevant nodes, adjust the visualization camera, and open the corresponding decision path. These agent-driven interface changes remain visible for users to inspect and modify.
]

= Preliminary Results

We implemented the proposed design as a web application using Vue.js and Vue Flow, with a Guideline Agent developed using the Claude Code SDK. A preliminary version is publicly available at #link("https://livingevidence.github.io/algochat/")[livingevidence.github.io/algochat/]. We demonstrated the prototype to guideline panel members using representative patient cases. Feedback was positive: experts felt that the Guideline Agent offered more functionality and interactivity than a static diagram, particularly by translating cases into visible pathways and exposing available options and node-level details within the shared interface.

Meanwhile, experts also highlighted two limitations. First, the pathway follows a fixed order, such as requiring prior treatment to be selected before HRR status, even though some clinical factors may merit earlier consideration. Second, the interface lacks a global view of potential treatment options, which become fully visible only after the user reaches the end of the pathway.

= Future Work

Future work will advance the prototype for living guideline review and clinical navigation through refined agent-guided interaction, broader scenario coverage, and structured evaluation of usability, pathway accuracy, and expert oversight.
