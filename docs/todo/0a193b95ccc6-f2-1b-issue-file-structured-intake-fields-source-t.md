---
id: 0a193b95ccc6
kind: task
title: 'F2.1b issue.File: structured intake fields (source, tier, ref, count, first_seen, last_seen) in frontmatter'
seq: 4808
status: todo
priority: p3
labels:
    - fabric
created: 2026-12-18T20:05:57.733999Z
---

Split from F2.1 (536a436d) when Sprint 929 was cut to MVP, 2026-12-18.
Problem: tier/ref/count live as body text (issue_intake.go feedbackMetadata parses it back).
Change: fields in frontmatter; body text still read for old items.
Acceptance: unit tests for each field and a legacy item.
Design: docs/design-bashy-fabric.md
Added at the Sprint 929 supervisor review, 2026-12-18: one identity helper for the older routes (meet adopt in yoke/pkg/meet/adopt.go, shape-feed), so they compute item identity as the declared route already does (source NUL native id through feedbackID); existing IDs keep resolving. The declared route needs nothing.
Reviewed 2026-12-18 (Sprint 930 supervisor review): held, not built. Inspected yoke/pkg/issue/intake.go and bashy/internal/agentos/issue_intake.go: tier and ref are body lines read back by one caller (feedbackMetadata, for the reply), and the count was moved on purpose to a host tally (seenTally) so repeats do not churn the committed file. No defect was found that structured fields would fix. Take up when a second consumer needs the fields.
