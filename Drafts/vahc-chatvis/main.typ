// VAHC poster submission draft
// Compile from repository root:
// typst compile --root . Drafts/vahc-chatvis/main.typ Drafts/vahc-chatvis/main.pdf

#import "../../template/amia-symposium.typ": amia-symposium

#show: amia-symposium.with(
  title: "Leveraging Visually Enhanced Interaction for EHR-Based Clinical Trial Matching: A Shared Workspace for Clinician--Agent Collaboration",

  authors: (
    ("Srinivasan Ravichandran, MS", (1,)),
    ("Umair Ayub, PhD", (2,)),
    ("Chueh Hsuan Hsu, MD, PhD", (2,)),
    ("Umar Afzal, MD", (2,)),
    ("Irbaz Bin Riaz, MD, PhD", (2,)),
    ("Huan He, PhD", (2,)),
  ),

  // Insert a hard line break after the third author.
  author-breaks: (3,),

  affiliations: (
    "School or Department, Arizona State University, Tempe, AZ",
    "Mayo Clinic Arizona, Phoenix, AZ",
  ),

  // Abstract will be entered separately in the submission system.
  abstract: none,

  keywords: (
    "Clinical Trial Matching",
    "Visual Analytics",
    "Human--AI Interaction",
    "Electronic Health Records",
  ),

  bib: bibliography("refs.bib", style: "american-medical-association"),
)

= Introduction

Clinical trial matching requires physicians and study coordinators to determine whether a patient's clinical history is compatible with complex eligibility criteria. This process depends on evidence such as diagnosis and stage, prior therapies, genomic findings, laboratory values, performance status, and the timing of clinical events. Although conversational agents offer a convenient way to ask patient-specific questions, clinical matching remains an information-intensive workflow that extends beyond a single prompt and response.

Three challenges limit current chat-based support. First, information is fragmented: relevant facts are distributed across different areas of Epic and other clinical sources, requiring repeated manual navigation and synthesis. Second, visual representation is limited: retrieved information is usually returned as text even when eligibility depends on trends, treatment intervals, or values within a specific time window. Third, interaction context is difficult to maintain: users move among eligibility criteria, missing information, patient history, and follow-up tasks, while a linear transcript provides little support for keeping important evidence visible or resuming work after a context switch.

To address these challenges, we propose a visually enhanced shared workspace for EHR-based clinical trial matching. The design combines an agent that retrieves and organizes patient evidence, visualizations that expose clinically meaningful temporal patterns, and interaction mechanisms that allow users to select, annotate, pin, and revise information. Conversation, agent output, and clinician-authored context remain visible in the same workspace until the user produces a reviewed eligibility summary that can be shared with another member of the clinical or research team.

// Replace this placeholder with the annotated prototype screenshot.
#figure(
  rect(
    width: 100%,
    height: 3.2in,
    fill: rgb("f3f5f7"),
    stroke: 0.8pt + rgb("7a8694"),
    inset: 12pt,
    align(center + horizon)[
      #set text(size: 11pt, fill: rgb("52606d"))
      FIGURE 1 PLACEHOLDER \
      Large annotated screenshot of the clinical trial matching interface. \
      Replace this box with the final high-resolution figure.
    ],
  ),
  placement: none,
  caption: [Overview of the proposed clinical trial matching workspace. Annotations identify (A) conversation and agent activity, (B) source-linked evidence, (C) temporal and criteria-focused views, (D) pins, sticky notes, and scratchpad, and (E) the reviewed handoff summary. These components remain visible as shared context for subsequent agent responses.],
) <fig-interface>

= Methods

We used an iterative, user-centered design process involving interface designers, physicians, and study coordinators. Clinical participants walked the design team through representative matching questions, the information they search for in Epic, the order of eligibility review, and when they record uncertainty or consult a colleague. These requirement discussions used the existing workflow as the starting point rather than predetermined interface features.

The team synthesized three workflow requirements: reduce repeated information gathering while preserving source verification; visualize temporal and comparative evidence when text is insufficient; and maintain working context across questions, patients, and interruptions. These requirements motivated the combination of agent-supported retrieval, visual analysis, and persistent interaction in one workspace #cite(<amershi2019guidelines>)#cite(<heer2012interactive>).

We translated the requirements into interface prototypes and used them to elicit concrete feedback. The design pairs chat with a shared clinical workspace (@fig-interface). The agent organizes source-linked evidence and flags missing or uncertain information; timelines, trends, and criteria cards expose temporal relationships; and pins, sticky notes, and a scratchpad preserve evidence and interpretations. These objects also become visible agent context, allowing users to revise the basis of a response. Iterations tested whether the components supported matching and a clear transition from evidence review to handoff.

= Results and Evaluation

Physicians and study coordinators reviewed the prototypes through feedback discussions centered on representative matching scenarios. They examined evidence gathering, time-dependent displays, note retention, and production of a handoff summary. This formative evaluation sought workflow mismatches and design problems before a controlled comparison with chat or manual review.

The discussions highlighted three concerns. Clinicians needed to see the source and status of agent-retrieved facts rather than rely on a fluent summary. Temporal views needed explicit links to the criterion being reviewed. Persistent objects also required context transparency: users needed to know which selections and notes were visible to the agent, who authored them, and whether they would enter the handoff.

In response, we strengthened provenance and missing-information cues, linked visual selections to criteria and follow-up questions, and made saved objects more visible and editable. We also separated the eligibility summary from exploratory notes. These changes shaped @fig-interface. The evaluation identifies design requirements and usability issues but does not establish gains in accuracy, efficiency, or clinical outcomes.

= Discussion and Future Work

The design challenge for a clinical question-answering agent extends beyond generating complete responses: evidence, temporal relationships, and working context must remain available for review and correction. The shared workspace preserves chat while supporting the transition from exploration to verified handoff. Persistent context is useful only when its source, authorship, status, and relationship to the agent are legible.

Future work will refine the prototype through scenario-based sessions and realistic cases with live EHR integration. Extensions include context controls, stronger provenance and missingness indicators, audit history, and role-specific handoff formats. A comparative study should measure task time, evidence-retrieval accuracy, workload, and summary quality relative to chat and the manual workflow.
