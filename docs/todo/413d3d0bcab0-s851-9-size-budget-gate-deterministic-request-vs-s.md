---
id: 413d3d0bcab0
kind: task
title: 'S851.9 size budget gate: deterministic request-vs-solution check (files, net lines, new deps/verbs, test ratio, time, tokens, dollars) that rejects over-scoped changes'
seq: 4243
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-13T08:49:06.4376Z
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: report, decide, fix, see it (one sprint)'
---

Owner, 2026-12-13: the KISS/MVP rule for the auto loops (D14) needs a deterministic, computed check against slop, over-engineering and overkill, not only instructions.

Change: one Go function used by both review paths (weave review / fix-agent review, and shaped-app repairGate).
- Budget at decision time from the item's kind, priority and estimate points. Defaults live in one YAML table; the owner's policy can tune them.
- Measure deterministically. Diff size reuses weaveReviewDiffStat (git diff --numstat; net lines, deletions credited). New dependencies come from go.mod and manifest diffs. New verbs or exported symbols come from a yc symbols before/after. Time comes from the timeline. Tokens and dollars come from usageledger.
- Verdict per dimension (actual/budget):
  - within budget: pass;
  - 1-2x: the reviewing agent records a one-line reason;
  - over 2x, a new dependency, or a new verb the item did not ask for: reject; redo smaller or split the extra into a backlog todo.
- Test lines must be between 0.3x and 3x the code lines.
- Totals are per item, so splitting a change does not evade the budget.
- The report (bashy-size-v1 JSON) goes on the timeline. Agents decide the outcome, not people (D12).
- Calibration from accepted-change medians per kind comes later, from the same data as the issue-flow ETA; start with fixed defaults.

Acceptance: fixtures cover a minimal fix (pass), a 3x diff (reject with the dimension named), a new dependency (reject), a no-test change (reject) and a split change summed per item (reject). S851.3's over-scope rejection uses this gate.
Design: docs/design-bashy-fabric.md D14.
