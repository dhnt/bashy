---
id: 536a436d3d7d
kind: task
title: 'F2.1 intake accepts every kind word: issue.File and the watch intake sink'
seq: 4225
status: done
priority: p2
labels:
    - fabric
created: 2026-12-13T08:28:34.060578Z
assignee: pool-26yp43evdscq2jul
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Bounded auto evolve: bounded kinds, a size check and bounded sprints (MVP)'
closed: 2026-12-18T22:07:08.778254Z
closed_by: pool-26yp43evdscq2jul
submitted_by: pool-26yp43evdscq2jul
submitted: 2026-12-18T22:06:01.469249Z
---

Reviewed 2026-12-18 (Sprint 929 supervisor review); cut to what remains.
Inspected: yoke/pkg/issue/intake.go (file: the kind switch accepts runtime, upgrade, bug, feature and refuses the rest), yoke/pkg/watch/intake.go (newIntakeSink refuses any kind but bug, feature, runtime; Deliver already files with Signature = source + NUL + rendered signature, so a declared source already gets identity sha256(source NUL native id) through feedbackID).
Problem: a declared source cannot file any other kind word (the idea feed had to use 'todo add' for kind idea).
Change (just enough): both checks accept any kind word of valid shape (issue.ValidWord), as 'todo add' does; runtime and upgrade keep their special handling.
Acceptance: unit tests: File with kind idea files and dedupes on repeat; a watch rule with kind idea builds and files; an ill-shaped kind is still refused with the fix named; runtime and upgrade behave as before; dedupe/reopen (L1) unchanged.
Tests: unit (yoke/pkg/issue, yoke/pkg/watch). Size: 1 point.
Not in this item: one identity helper for meet adopt and shape-feed (moved to F2.1b 0a193b95; the declared route needs nothing), structured intake fields (F2.1b).
Design: docs/sprint-929-master-execution-plan.md
