---
id: 68c959b1e258
kind: feature
title: 'S881.2: upkeep budget: one record per root with inheritance, repeat check, cool-down; a failed run files a finding with its parent'
seq: 4474
status: done
priority: p1
labels:
    - upkeep
reporter: owner
created: 2026-12-15T14:04:24.13216Z
assignee: pool-k5p7hi5dhntagf3x
sprint: 881
sprint_id: c68416d7-32a2-5ce5-b6d6-59685ce065b2
sprint_title: 'Self upkeep: one loop detects and upgrades bashy and what it runs on'
closed: 2026-12-15T15:00:50.736109Z
closed_by: claude-fable5.2
---

Spec: docs/plan-self-upkeep-loop.md. Section 'Stop rules: one budget per root'. Builds on the parent and depth of Sprint 879 and the stop rules of Sprint 880; cost limits reuse the steward allowance and the resource caps.

Reuse the existing upgraders behind the target record (bashy self update, gotoolchain.Ensure, bashy tool upgrade, shape incoming/pull, the outpost puller); do not rewrite them. Smallest change that closes the story, a test that fails without it. Out of scope: everything under 'Not in this plan', other stories, any release.
