---
id: 9f6b1217e29d
kind: feature
title: Warn when a sprint manager ranks below a worker it leads
seq: 1798146148
status: todo
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T11:16:21.728638Z
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
---

Owner, 2026-12-27: a lower model should not supervise a higher one without a warning.

Today a manager is only checked against the fixed level L4 (yoke pkg/weave/sprint_band_gate.go: "manager fallback", recorded, goes ahead), and a reviewer against the author (sprint_grade.go). Nothing found compares a manager with the workers it leads, so an L4 manager over an L5 worker gives no notice.

Done when: assigning or leasing a worker of a higher current level than the manager prints one line naming both agents, both levels and an eligible manager if there is one, and records it on the card; the work still goes ahead; equal or lower workers give no notice; an unknown or provisional level is stated as such and never reported as certain. Tests cover higher, equal, lower and unknown, with scripted agents. First check whether another path already does this.

Whether to refuse and not only warn is decided later, when it is known if agents act on the warning.

## Confirmed by a run, and one addition (2026-12-27)

In an isolated home: an L3 manager was warned and recorded; an L4 worker then claimed a story under it with no notice. Also, a manager claimed a story, submitted it and accepted it ("I checked myself") with no notice. By default no review is required, so it may go ahead, but the acceptance must say on the card and on screen that author and judge are the same agent.

