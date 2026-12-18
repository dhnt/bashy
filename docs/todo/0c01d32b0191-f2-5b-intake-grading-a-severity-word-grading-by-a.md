---
id: 0c01d32b0191
kind: feature
title: 'F2.5b intake grading: a severity word, grading by a rule file, no automatic p0 on runtime reports, written meaning of the levels'
seq: 4815
status: todo
priority: p3
labels:
    - fabric
created: 2026-12-18T21:05:19.539472Z
---

Split from F2.5 (ed2945e6) at the Sprint 929 supervisor review, 2026-12-18; needs its own review first.
Found at source: the triage seat already sets priority and points on a fix (triage_duty.go); issue.File still turns every runtime report into a p0 bug before triage (yoke/pkg/issue/intake.go), which is one cause of 67 open p0 items on 2026-12-18.
Candidates, each to be justified against what triage already does: (1) drop the automatic p0 so an untriaged item has no priority; (2) severity s1-s4 as a fact apart from priority (s1 data loss, security hole or unusable for everyone; s2 a function fails, no workaround; s3 fails with a workaround, or healed itself; s4 cosmetic or a wish); (3) a default rule file that grades by class and recurrence before the triage seat is asked, a test in place of a model's judgment; (4) the meaning of p0-p3 written once where help and the kb cite it (p0 interrupt, p1 next, p2 scheduled backlog, p3 parked until it recurs). The rule reads recorded facts only, never report text.
Reviewed 2026-12-18 (Sprint 930 supervisor review): one part taken as S930.1 (a16f1ee759ad): the written meaning of the levels. The rest is held. Correction of this todo's own text: on 2026-12-18 none of the 67 open p0 items came from intake (no fb- item is open at p0; two are open with no priority), so the automatic p0 on runtime reports is not a cause of the open p0 count; that claim was wrong.
