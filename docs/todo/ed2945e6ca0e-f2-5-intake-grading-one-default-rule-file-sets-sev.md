---
id: ed2945e6ca0e
kind: feature
title: 'F2.5 intake grading: one default rule file sets severity (s1-s4) and the steward''s action; a runtime report is no longer p0 by default'
seq: 4810
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-18T20:12:06.173288Z
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Intake rod: one list of sources, any kind, one identity (MVP)'
---

Problem: issue.File turns every runtime report into a p0 bug (yoke/pkg/issue/intake.go, case "runtime"); there is no severity field and no written meaning for p0-p3; 67 open p0 items on 2026-12-18. The router (routeSourceTodo, yoke/pkg/shape/triage.go) decides from the host autonomy level alone and never reads the grade: on an auto host a cosmetic report and a data-loss panic both queue a fix agent.
Change (just enough): (1) an item carries severity s1-s4, a fact set at intake; (2) one default rule file (data, shapeable, thresholds as data) maps class and facts (recurrence, recurrence after a fix, workaround, documented upstream flag, actionable) to severity and an action; (3) the action is park, backlog or fix-now, and the priority written is its record: park p3, backlog p2, fix-now p1 (p0 for s1); (4) routeSourceTodo reads the action first and applies the autonomy level only to fix-now, so park and backlog never queue an agent or raise a card; (5) the hard-coded runtime -> p0 is replaced by the rule; (6) the meaning of s1-s4, p0-p3 and the three actions is written once where 'todo add --help' and the kb can cite it.
Levels: s1 data loss, security hole or unusable for everyone; s2 a function fails, no workaround; s3 fails with a workaround, or healed itself; s4 cosmetic or a wish. p0 interrupt current work; p1 next in this or the next sprint; p2 scheduled backlog; p3 parked until it recurs.
Actionable: the item has a stable signature or a reproduction. A person's report is not actionable until an agent reproduces it.
Default rule, severity: panic s2 (s1 on recurrence after a fix); self-heal s3 (s2 when the same heal recurs); exit and otel s3; flag-wish s4 feature, bug s2 when the flag is documented upstream; a person's report unsorted until triage; upgrade keeps its own priority.
Default rule, action: s1 fix-now; s2 fix-now when actionable, else backlog at p1; s3 backlog, fix-now on the third sighting; s4 park. Recurrence after a fix raises the action one step. Kind question goes to triage, idea is parked, upgrade keeps its schedule.
Acceptance: unit tests, one per rule row, plus a changed threshold in the rule file changing the result; a runtime report with no matching rule is not p0; on an auto host an s4 item queues no agent and an actionable s2 item does; on an observe host nothing is queued (unchanged); dedupe/reopen (L1) unchanged; an item filed before this change still reads.
Not in this item: re-grading existing items (mass change), a blocks link, a tally action (no item on first sight), a contain-first action (rollback and quarantine stay with the existing self-heal rules), a cap on concurrent fixes, any view.
Prior art: inside bashy, priority p0-p3, the autonomy levels (observe, approve, auto) and the precedent rules in yoke/pkg/decision exist; severity and a graded action do not. Outside, severity kept apart from priority is common practice (ITIL impact and urgency give priority; Bugzilla keeps both fields); recorded from memory, not a fresh search. Pitfall: a rule that raises priority or starts a fix from untrusted report text; the rule reads recorded facts only (class, count, tier, actionable), never the text. Taken: the split and four levels each. Not taken: any external tracker or scoring scheme.
Design: docs/design-bashy-fabric.md
