---
id: 0a193b95ccc6
kind: task
title: 'F2.1b issue.File: structured intake fields (source, tier, ref, count, first_seen, last_seen) in frontmatter'
seq: 4808
status: todo
priority: p2
labels:
    - fabric
created: 2026-12-18T20:05:57.733999Z
---

Split from F2.1 (536a436d) when Sprint 929 was cut to MVP, 2026-12-18.
Problem: tier/ref/count live as body text (issue_intake.go feedbackMetadata parses it back).
Change: fields in frontmatter; body text still read for old items.
Acceptance: unit tests for each field and a legacy item.
Design: docs/design-bashy-fabric.md
