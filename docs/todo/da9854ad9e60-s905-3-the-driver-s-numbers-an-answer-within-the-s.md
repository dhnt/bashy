---
id: da9854ad9e60
kind: story
title: 'S905.3 The driver''s numbers: an answer within the set time, the limit on stories waiting for review, findings back to the author'
seq: 4656
status: todo
priority: p1
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T07:08:37.091747Z
sprint: 905
sprint_id: b84ddcc6-c510-56db-99f3-da93162af753
sprint_title: 'The conductor''s loop built in: one driver takes a sprint from backlog to done'
---

Cut from b279b83ee4f2 on 2026-12-16 when that story became the two states and the gate (Sprint 908). This story keeps: the ENGAGE duty (a question or blocker answered with a decision within the set time, default 10 minutes; the oldest unanswered question in the steward's status); the limit on submitted stories that stops new dispatch until it drains (it counts the submitted state of Sprint 908); review findings returned to the authoring session, resumed, before a different worker is tried. Prior art: docs/research-agent-workflow-prior-art-2026-12.md. Depends on S905.1 and on Sprint 908 for the submitted state.

## Review limits belong to the driver's numbers (owner, 2026-12-16)

Review is short and bounded: four questions (spec, design, security, tests present and passing), ten minutes, a token budget in proportion to the change, one round of changes; doubts become named tests; after one round accept with follow-ups or hand to a different worker. See docs/reference-conducting-model-2026-12-15.md, "Review is short". The driver applies these limits as settings and reports review time and tokens per story.
