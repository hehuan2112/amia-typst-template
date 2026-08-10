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

= Methods and System Design

== User Study and Iterative Design

To identify user needs and understand the complexity of the guideline review process, we began with a formative user study with guideline panelists. We discussed how panelists reviewed the clinical algorithm during guideline development and updates, and identified the functions needed to support this work. Because the underlying algorithm contains many interdependent clinical decisions, we then worked with the panelists to examine its structure and created mockups that explored alternative visual and interaction designs. The mockups were reviewed with the panelists, and their design feedback was used to refine the requirements before we implemented the current prototype (@fig-system).

== Graph-Based Visualization

To foreground the logic of the clinical algorithm, the central workspace uses a graph-based visualization. Nodes represent the key components of each decision, including prior treatments, biomarker tests, special clinical circumstances, and treatment options. The interface determines which nodes to display according to the guideline logic and the user's current selections, allowing the visualization to focus on the decision structure relevant to the case.

Directed links encode dependencies between decisions. Light-gray links represent relationships that have not been activated because the corresponding conditions may not be satisfied. Animated blue dotted links show the active decision process produced by the user's selections, making the sequence of triggered relationships visually distinct from the remaining possibilities.

== Interaction Design

Interaction is organized through a three-column layout. The left column contains the conversational chat and related controls. The center column contains the graph-based diagram. The right column serves as a detail panel: when a user selects any node, it displays information about that node, such as details of a biomarker test, together with the node's location in the source guideline, including the relevant section or recommendation.

When a selection is made, the viewport automatically pans and zooms to fit the currently visible nodes. Downstream nodes and connections update in response to the selected node and its associated conditions. As the user proceeds, the applicable pathway is progressively revealed from left to right, allowing changes in the decision process to be followed step by step.

= Preliminary Results

We used prototype walkthroughs with guideline panel members to obtain formative feedback. Reviewers explored representative patient descriptions and inspected pathways, options, and explanations. They reported that the prototype conveyed basic pathway information and that focused highlighting helped them follow a case through the graph.

The walkthroughs also exposed a central problem: real decisions do not always behave like a tree. Multiple options may remain valid, prior treatments create distant dependencies, and incomplete information may prevent a single path. Reviewers emphasized deeper integration with realistic clinical scenarios. This early evaluation does not establish improvements in accuracy, efficiency, or outcomes.

// #pagebreak()

= Discussion and Future Work

We treat a living guideline as a versioned knowledge artifact and an interactive visual object. A typed clinical graph is separated from reproducible Typst rendering and interaction. Agent reasoning appears as visible state--selected conditions, highlighted edges, unresolved variables, and alternatives--rather than being hidden inside a response.

Next, independent clinical review and regression tests will assess graph correctness across versions. Scenario-based testing will compare interactive and static algorithms using pathway accuracy, time, workload, missing-information detection, and correction of agent errors. We will also measure the effort and error rate of implementing a living update. Future work will address multi-path recommendations, uncertainty, contraindications, patient preferences, temporal history, and version differences. Clinical use requires governance, provenance, security, and further validation.
