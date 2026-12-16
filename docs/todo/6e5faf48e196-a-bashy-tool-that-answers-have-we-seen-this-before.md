---
id: 6e5faf48e196
kind: feature
title: A bashy tool that answers "have we seen this before?" for triage agents
seq: 4705
status: todo
priority: p3
labels:
    - triage
created: 2026-12-16T19:26:56.035416Z
---

Owner, 2026-12-16, on the auto-evolve flow (sources -> intake -> backlog todo -> triage): deciding whether a report was seen before is not a step of the workflow. Intake stays as is and triage decides. It could be a bashy tool made available to agents, which a triage agent uses when it wants: for example a RAG search, a simple match, or "jev".

"jev" is the owner's name for the small typed-decision model from nanopipe Sprint 759, reached through `bashy decide` (Sprint 760 story N3, 2675261f: typed local decisions at bashy decision points; plan docs/sprint-760-master-execution-plan.md; docs/agentic-constructs.md section on nanopipe/jev). "Is this report the same as that todo?" is a yes/no question with a score, which is the shape `bashy decide` is designed for. Sprint 760 is in backlog and N3 waits for the Sprint 759 report and an owner go, so this method is later; the todo's own final triage verdict is already listed in N5 as a training label.

Sketch, to be checked against prior art before any story (rule of 2026-12-16): one command that takes a report's text or a todo id and returns candidate matches from the todo store as data (--json): the matching item, a score, and which method found it. It only reports; it never merges, closes or edits. Methods are selectable, simplest first: simple match, search, then the local decision model when `bashy decide` exists.

What exists inside bashy to read first: the duplicate check inside examples/triage/triage.bsh (same source link, or the same cleaned-up title, against open stories); bashy kb search and kb ask; the semantic recall behind `yc recall`; the exact-signature id in yoke pkg/issue/intake.go; the Sprint 760 plan.

Non-goals: no change to intake, no automatic merge, no new workflow step.

Verification: fixture tests per method on a small todo store, including the no-match answer.
