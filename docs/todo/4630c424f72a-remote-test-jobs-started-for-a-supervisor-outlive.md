---
id: 4630c424f72a
kind: enhancement
title: 'Remote test jobs started for a supervisor outlive their use: give them an owner, a lease and a cancel'
seq: 5035
status: todo
priority: p2
labels:
    - supervision
created: 2026-12-22T10:59:41.167646Z
---

Remote supervision retrospective (Sprint 956 story 1): old test jobs on the gate host lingered for hours and reported long after their results were used; watches expired. Wanted: a job started on another host for a supervision cycle records its owner and purpose, ends with its lease, and can be cancelled by its owner; its record says when the result is no longer wanted.
