---
id: 536a436d3d7d
kind: task
title: 'F2.1 issue.File: structured intake fields (source, tier, ref, count, first_seen, last_seen), every kind word, one identity helper'
seq: 4225
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-13T08:28:34.060578Z
sprint: 853
sprint_id: f31ec473-8a96-53ff-9576-835d9c8f3f53
sprint_title: 'Sources: declared intake, one item writer (F2)'
---

Problem: tier/ref/count live as body text (issue_intake.go feedbackMetadata parses it back); File accepts only runtime/bug/feature; three dedupe formulas (intake fb-, shape-feed, meet adopt).
Change: fields in frontmatter (body text still read for old items); any kind from 'todo kinds'; identity = sha256(source\0native_id) helper used by all writers; existing IDs keep resolving.
Acceptance: unit tests for each field, kind and a legacy item; dedupe/reopen behaviour (L1) unchanged.
Design: docs/design-bashy-fabric.md
