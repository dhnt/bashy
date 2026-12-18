---
id: 413d3d0bcab0
kind: task
title: 'S851.9 spree check, first cut: size against points and new-dependency gate on the weave review'
seq: 4243
status: done
priority: p2
labels:
    - fabric
created: 2026-12-13T08:49:06.4376Z
assignee: pool-26yp43evdscq2jul
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Bounded auto evolve: bounded kinds, a size check and bounded sprints (MVP)'
closed: 2026-12-18T22:05:48.77865Z
closed_by: pool-26yp43evdscq2jul
submitted_by: pool-26yp43evdscq2jul
submitted: 2026-12-18T22:04:17.553862Z
---

Owner, 2026-12-13: the KISS/MVP rule for the auto loops (D14) needs a deterministic, computed check, not only instructions. Reviewed 2026-12-18 (Sprint 929 supervisor review); cut again to what remains.
Inspected: yoke/pkg/weave/weave_review.go weaveReviewDiffStat (files and insertions of a run against its base); a triaged fix already carries points, its size, set by the triage seat (triage_duty.go); no size or over-scope gate was found in yoke/pkg or bashy/internal (searched: over-scope, size budget, bashy-size-v1).
Change (just enough): on the weave review path only, one Go function compares the run's net production lines (test and doc files not counted) with a budget of points times lines-per-point, the one new setting; and reads go.mod diffs for a new dependency.
Verdict, in everyday words (D15): just enough, up to 1.5x, pass; a bit much, 1.5x to 3x, the reviewing agent records a one-line reason; spree, over 3x, or a new dependency the item did not ask for, or over 400 net production lines whatever the budget: the review is rejected with the dimension named and the fix (redo smaller, or split the extra into a backlog todo). The report (bashy-size-v1 JSON) goes on the run's review record.
Acceptance: unit tests with fixture diffs: a minimal fix (just enough), a 2x diff (a bit much), a 4x diff (spree, dimension named), a new dependency (spree), a 500-line change inside a large budget (spree), a change whose extra lines are all tests (just enough); an item with no points is not gated and says so.
Tests: unit (yoke/pkg/weave). Size: 2 points.
Not in this item (S851.9b d0d46930): the shaped-app repairGate path, totals per item across several runs, a budget table by kind, and every check already listed there.
Evidence for the thresholds: arXiv 2612.04613, arXiv 2611.34875, the Cisco/SmartBear review study.
Design: docs/design-bashy-fabric.md D14; docs/sprint-929-master-execution-plan.md
