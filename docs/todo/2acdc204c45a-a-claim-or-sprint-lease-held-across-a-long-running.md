---
id: 2acdc204c45a
kind: bug
title: A claim or sprint lease held across a long-running job lapses mid-run
seq: 5036
status: todo
priority: p2
labels:
    - supervision
created: 2026-12-22T10:59:41.448493Z
---

Remote supervision retrospective (Sprint 956 story 1), supervised side: a pin-bump lease lapsed during long test runs and another agent finished the pin move. Wanted: a lease held by an agent with a tracked running job is renewed while the job runs, or the lapse is announced to the holder before another agent takes it.
