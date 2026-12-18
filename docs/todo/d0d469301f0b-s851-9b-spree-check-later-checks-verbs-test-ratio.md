---
id: d0d469301f0b
kind: feature
title: 'S851.9b spree check, later checks: verbs, test ratio, cost stop during a run, smell checks, calibration'
seq: 4812
status: todo
priority: p3
labels:
    - fabric
created: 2026-12-18T20:53:43.255918Z
---

Split from S851.9 (413d3d0b) when Sprint 929 was cut to MVP, 2026-12-18. Taken up only after the first cut has run on real changes, and only after its own review for just enough.
- New verbs or exported symbols the item did not ask for (yc symbols before and after): spree.
- Test lines between 0.3x and 3x the code lines; a no-test change is rejected.
- Time from the timeline, tokens and dollars from usageledger; at 2x the budget the run stops during the run, records why, and retries smaller or goes up one level (SWE-Effi arXiv 2509.09853; arXiv 2604.22750).
- Two smell checks per diff: duplicated blocks of 5 or more added lines; swallowed errors (an empty error branch or a discarded err). Either means spree (GitClear 2026).
- Calibration from accepted-change medians per kind, from the same data as the issue-flow ETA.
- Loop measure: cost per accepted change, reported by bashy issue flow.
- A kb page for all users in the shipped defaults, 'spree and just enough', one example each.
- Deferred further: the hunk-necessity oracle (revert each hunk and rerun tests, arXiv 2611.34875); only if the size gate proves too coarse.
Design: docs/design-bashy-fabric.md D14.
Added at the Sprint 929 supervisor review, 2026-12-18: the shaped-app repairGate path; totals per item across several runs, so splitting a change does not evade the budget; a budget table by kind for items that carry no points.
Reviewed 2026-12-18 (Sprint 930 supervisor review): held, not built. The first cut (S851.9, yoke 68307d89 and 75954d05) has run on no real change yet, and this todo's own rule is to wait for that. Take up with the first verdicts from real reviews.
