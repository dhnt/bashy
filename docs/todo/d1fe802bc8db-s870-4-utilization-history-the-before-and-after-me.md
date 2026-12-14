---
id: d1fe802bc8db
kind: feature
title: 'S870.4: utilization history, the before and after measure'
seq: 4417
status: done
priority: p1
labels:
    - fleet
created: 2026-12-14T17:41:30.416908Z
assignee: codex-3f22cd15
sprint: 870
sprint_id: 8ab00198-884b-5ed7-8349-3148868fbf18
sprint_title: 'Fleet dispatch: score assignments from quota, host and repo readings'
closed: 2026-12-14T18:58:14.583495Z
closed_by: claude-opus5.5
---

Design: docs/design-fleet-dispatch.md. Repo: yoke.
Problem: there is no number that says whether dispatch is good: how much quota is lost at each reset, how long agents sit idle while work is pending.
Behavior: bashy resources utilization --history [--json]: per account window, quota unused at reset; idle-while-pending minutes; accepted stories per quota-%. Reads the forecast history (cycles already derived in yoke/pkg/llmbudget/forecast.go) and the sprint threads. Every figure names its source; no history says so.
Tests: fixture history gives known figures; a window with no history is reported, never guessed.
Independent of S870.1-3; run first on real data for the baseline.
