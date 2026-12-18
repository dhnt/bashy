---
id: 536a436d3d7d
kind: task
title: 'F2.1 issue.File and the watch intake sink: every kind word, one identity helper'
seq: 4225
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-13T08:28:34.060578Z
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Bounded auto evolve: the intake rod, graded intake and bounded sprints (MVP)'
---

Problem: issue.File accepts only runtime/bug/feature, and the watch intake sink has its own check for the same three (yoke/pkg/watch/intake.go); three dedupe formulas (intake fb-, shape-feed, meet adopt).
Change: any kind from 'todo kinds' in both places; identity = sha256(source\0native_id) helper used by all writers; existing IDs keep resolving.
Acceptance: unit tests for a non-default kind through File and through a watch rule, the identity helper, and a legacy item; dedupe/reopen behaviour (L1) unchanged.
Not in this item: structured intake fields in frontmatter (split out, see the F2.1b todo).
Design: docs/design-bashy-fabric.md
