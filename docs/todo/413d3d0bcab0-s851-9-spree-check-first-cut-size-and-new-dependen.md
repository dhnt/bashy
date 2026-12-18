---
id: 413d3d0bcab0
kind: task
title: 'S851.9 spree check, first cut: size and new-dependency gate with three verdicts'
seq: 4243
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-13T08:49:06.4376Z
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Bounded auto evolve: the intake rod, graded intake and bounded sprints (MVP)'
---

Owner, 2026-12-13: the KISS/MVP rule for the auto loops (D14) needs a deterministic, computed check against slop, over-engineering and overkill, not only instructions. Cut to its minimum on 2026-12-18 for Sprint 929; the rest is S851.9b.
Change (just enough): one Go function used by both review paths (weave review / fix-agent review, and shaped-app repairGate).
- Budget: net production lines per item, from the item's kind. Defaults live in one YAML table the owner's policy can tune. F2.5 hands the same number to the fix brief.
- Measure: git diff --numstat (reuses weaveReviewDiffStat), net lines with deletions credited, production code only; test and doc lines are not counted. New dependencies come from go.mod and manifest diffs.
- Verdict, in everyday words (D15): just enough, up to 1.5x budget, pass; a bit much, 1.5x to 3x, the reviewing agent records a one-line reason; spree, over 3x, or a new dependency the item did not ask for, or over 400 net production lines whatever the budget: reject, redo smaller or split the extra into a backlog todo.
- Totals are per item, so splitting a change does not evade the budget.
- The report (bashy-size-v1 JSON) goes on the timeline. Agents decide the outcome, not people (D12).
Acceptance: fixtures cover a minimal fix (just enough), a 2x diff (a bit much, reason required), a 4x diff (spree, the dimension named), a new dependency (spree), a 500-line change inside a large budget (spree, hard cap), a change whose extra lines are all tests (just enough) and a split change summed per item (spree). S851.3's over-scope rejection uses this gate.
Not in this item (S851.9b): new verbs and exported symbols, the test-line ratio, time, token and dollar budgets with the stop during a run, the duplicated-block and swallowed-error checks, calibration from accepted changes, the cost-per-accepted-change measure, the kb page.
Evidence for the thresholds: arXiv 2612.04613 (patches 1-1.5x the reference resolve best), arXiv 2611.34875 (agents' extra lines are mostly tests and docs), the Cisco/SmartBear review study (review falls off above 200-400 changed lines).
Design: docs/design-bashy-fabric.md D14.
