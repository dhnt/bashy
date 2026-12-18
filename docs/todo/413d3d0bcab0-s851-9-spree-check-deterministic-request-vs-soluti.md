---
id: 413d3d0bcab0
kind: task
title: 'S851.9 spree check: deterministic request-vs-solution gate (files, net lines, new deps/verbs, test ratio, time, tokens, dollars) that stops a spree and enforces just enough'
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

Addendum (state-of-the-art research, 2026-12-13). These refinements replace the thresholds above:
- Count production code only. Agents' extra lines are mostly tests (61%) and docs (13%) (arXiv 2611.34875). The size budget covers non-test, non-doc lines. Tests keep the 0.3x-3x band, and docs are not budgeted.
- Ratio bands (arXiv 2612.04613): patches 1-1.5x the reference resolve best, and over 10x resolve far worse.
  - up to 1.5x budget: pass;
  - 1.5-3x: the reviewing agent records a one-line reason;
  - over 3x: reject.
- Hard cap: over 400 net production lines forces a split, whatever the budget. Review effectiveness falls above about 200-400 changed lines (Cisco/SmartBear review study).
- Cost is checked during the run, not after. Agent accuracy peaks at middle cost, and expensive runs are mostly failures (SWE-Effi arXiv 2509.09853; arXiv 2604.22750). At 2x the token, dollar or time budget, the run stops, records why, and retries smaller or escalates one level.
- Two smell checks, deterministic and per diff:
  - duplicated blocks of 5 or more lines added (GitClear 2026 reports duplication up 81%);
  - swallowed errors, such as an empty error branch or a discarded err (GitClear reports error hiding up 47%; bashy's rule is fail loud).
  Either one means reject.
- Loop measure: cost per accepted change (tokens, dollars, time), reported by bashy issue flow.
- Defer the hunk-necessity oracle (revert each hunk and rerun tests, as in 2611.34875). It is deterministic but costly. Add it only if the size gate proves too coarse in real use.

Addendum (terms, 2026-12-13, D15): this gate is the **spree check**. Its verdicts are reported in everyday words:
- **just enough**: pass, up to 1.5x;
- **a bit much**: a reason is recorded, 1.5-3x;
- **spree**: redo smaller or split, over 3x, or a smell (new dependency, duplicated block, swallowed error, cost at 2x).
The --json report carries the numbers. Acceptance adds a kb page for all users, "spree and just enough", in the shipped defaults. It explains both words with one example each.
