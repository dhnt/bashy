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
sprint_title: 'Bounded auto evolve: the intake rod, graded intake and bounded sprints (MVP)'
---

Problem: issue.File turns every runtime report into a p0 bug (yoke/pkg/issue/intake.go, case "runtime"); there is no severity field and no written meaning for p0-p3; 67 open p0 items on 2026-12-18. The router (routeSourceTodo, yoke/pkg/shape/triage.go) decides from the host autonomy level alone and never reads the grade: on an auto host a cosmetic report and a data-loss panic both queue a fix agent.
Owner rule (2026-12-18): auto fix only what is inherently bounded. Bugs and runtime errors mostly are; features are not. Kind sets the default; two checks decide.
Check 1, the item carries its own done-check: a stable signature or a reproduction ("actionable"). A person's report is not actionable until an agent reproduces it.
Check 2, the fix stays inside a size budget: the budget (files, net lines) is a threshold in the rule file and travels in the fix brief; a fix that outgrows it stops and the item goes to backlog at p1 for a person to decide. The gate that measures it is the spree check, S851.9 (413d3d0b); this item supplies the threshold and the hand-back, not a second gate.
Change (just enough): (1) an item carries severity s1-s4, a fact set at intake; (2) one default rule file (data, shapeable, thresholds as data) maps kind, class and facts (recurrence, recurrence after a fix, workaround, documented upstream flag, actionable) to severity and an action; (3) the action is park, backlog or fix-now, and the priority written is its record: park p3, backlog p2, fix-now p1 (p0 for s1); (4) fix-now needs check 1, and its brief carries check 2; (5) routeSourceTodo reads the action first and applies the autonomy level only to fix-now, so park and backlog never queue an agent or raise a card; (6) the fix brief says that anything the agent discovers is filed parked, never fix-now, so an auto fix does not feed the loop; (7) the hard-coded runtime -> p0 is replaced by the rule; (8) the meaning of s1-s4, p0-p3, the three actions and the two checks is written once where 'todo add --help' and the kb can cite it.
Levels: s1 data loss, security hole or unusable for everyone; s2 a function fails, no workaround; s3 fails with a workaround, or healed itself; s4 cosmetic or a wish. p0 interrupt current work; p1 next in this or the next sprint; p2 scheduled backlog; p3 parked until it recurs.
Default rule, severity: panic s2 (s1 on recurrence after a fix); self-heal s3 (s2 when the same heal recurs); exit and otel s3; flag-wish s4 feature, bug s2 when the flag is documented upstream; a person's report unsorted until triage; upgrade keeps its own priority.
Default rule, action: kind bug or a runtime class: s1 fix-now; s2 fix-now when actionable, else backlog at p1; s3 backlog, fix-now on the third sighting when actionable; s4 park. Kind feature: backlog, never fix-now, whatever the severity; the owner may widen which kinds run by editing the rule file. Recurrence after a fix raises the action one step. Kind question goes to triage, idea is parked, upgrade keeps its schedule.
Acceptance: unit tests, one per rule row, plus a changed threshold in the rule file changing the result; a runtime report with no matching rule is not p0; on an auto host an s4 item, a feature and a not-actionable s2 bug queue no agent, and an actionable s2 bug does; the fix brief carries the size budget and the parked-discoveries line; an item filed by a fix run lands parked; on an observe host nothing is queued (unchanged); dedupe/reopen (L1) unchanged; an item filed before this change still reads.
Not in this item: the spree check itself (S851.9), re-grading existing items (mass change), a blocks link, a tally action (no item on first sight), a contain-first action (rollback and quarantine stay with the existing self-heal rules), a cap on concurrent fixes, a new autonomy level or setting (observe, approve and auto stay as they are), any view.
Prior art: inside bashy, priority p0-p3, the autonomy levels (observe, approve, auto), the spree check design (design-bashy-fabric.md D14) and the precedent rules in yoke/pkg/decision exist; severity and a graded action do not. Outside, severity kept apart from priority is common practice (ITIL impact and urgency give priority; Bugzilla keeps both fields); recorded from memory, not a fresh search. Pitfall: a rule that raises priority or starts a fix from untrusted report text; the rule reads recorded facts only (kind, class, count, tier, actionable), never the text. Taken: the split and four levels each. Not taken: any external tracker or scoring scheme, the six-level driving ladder.
Design: docs/design-bashy-fabric.md
