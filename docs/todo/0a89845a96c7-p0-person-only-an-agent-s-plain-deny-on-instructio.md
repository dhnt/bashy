---
id: 0a89845a96c7
kind: task
title: 'P0 person-only: an agent''s plain deny on instruction settles a person-only request (need.go checkNeedDecider, Sprint 791 design)'
seq: 4619
status: todo
priority: p0
created: 2026-12-16T04:04:42.044083Z
sprint: 910
sprint_id: 614fac95-0ab6-56c3-8c5d-0053e8a6a61e
sprint_title: 'One-tap approval for the person: on the machine now, from a phone next'
---

From Codex partial review of 40a3614d (/private/tmp/s898-review/codex-review-40a3614d.md, finding 1a). yoke pkg/ask/need.go ~459 lets an agent record a plain deny on a request with a non-delegable risk tag when it passes --on-instruction; pinned by pkg/ask/instruction_test.go ~96. Blocks person-only acceptance of 6571a4450693. Preserve configured semantics pending conductor review; decide whether a person-only deny must also be the person's own act.
