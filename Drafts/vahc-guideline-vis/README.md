# VAHC Guideline Visualization Draft

This directory develops a poster submission about a Typst-rendered, graph-based, agent-navigable visualization of the ASCO mCRPC living guideline.

## Files

- `main.typ`: English extended-abstract draft
- `refs.bib`: initial references
- `CONCEPT.md`: Chinese framing, figure plan, evaluation strategy, and submission checklist
- `main.pdf`: compiled preview (generated locally)

## Compile

From the repository root:

```bash
typst compile --root . drafts/vahc-guideline-vis/main.typ drafts/vahc-guideline-vis/main.pdf
```

## Current status

The author and affiliation blocks were copied from `drafts/vahc-chatvis/main.typ`. They remain provisional. The manuscript deliberately avoids invented participant counts or effectiveness results. Replace the Figure 1 placeholder and reconcile every implementation and evaluation claim with the actual system and study records before submission.
