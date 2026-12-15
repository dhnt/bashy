---
id: 88fc5158d943
kind: feature
title: 'S881.3: upkeep target bashy: apply mode with rollback'
seq: 4475
status: done
priority: p1
labels:
    - upkeep
reporter: owner
created: 2026-12-15T14:04:24.567578Z
assignee: pool-k5p7hi5dhntagf3x
sprint: 881
sprint_id: c68416d7-32a2-5ce5-b6d6-59685ce065b2
sprint_title: 'Self upkeep: one loop detects and upgrades bashy and what it runs on'
closed: 2026-12-15T15:00:54.513853Z
closed_by: claude-fable5.2
---

Spec: docs/plan-self-upkeep-loop.md. Detection per target, bashy. Closes bashy todo 334a8f4c8c9f (self update auto mode that applies at the next start, with rollback). Never replace the binary of a running shell in place: stage and swap at the next start.

Reuse the existing upgraders behind the target record (bashy self update, gotoolchain.Ensure, bashy tool upgrade, shape incoming/pull, the outpost puller); do not rewrite them. Smallest change that closes the story, a test that fails without it. Out of scope: everything under 'Not in this plan', other stories, any release.
