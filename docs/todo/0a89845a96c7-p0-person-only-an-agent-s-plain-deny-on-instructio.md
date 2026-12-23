---
id: 0a89845a96c7
kind: task
title: 'P0 person-only: an agent''s plain deny on instruction settles a person-only request (need.go checkNeedDecider, Sprint 791 design)'
seq: 4619
status: todo
priority: p2
created: 2026-12-16T04:04:42.044083Z
---

Backlog since 2026-12-23: waits for the design in Sprint 966 (5866b8bac32f); built in the sprint that follows it.

Triage 2026-12-23: stays in 910; settle with 5866b8bac32f. A deny by an agent stops something and starts nothing, so it is not urgent.

## Original text

From Codex partial review of 40a3614d (/private/tmp/s898-review/codex-review-40a3614d.md, finding 1a). yoke pkg/ask/need.go ~459 lets an agent record a plain deny on a request with a non-delegable risk tag when it passes --on-instruction; pinned by pkg/ask/instruction_test.go ~96. Blocks person-only acceptance of 6571a4450693. Preserve configured semantics pending conductor review; decide whether a person-only deny must also be the person's own act.
