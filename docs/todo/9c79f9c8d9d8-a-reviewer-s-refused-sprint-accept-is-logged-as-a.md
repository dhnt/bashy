---
id: 9c79f9c8d9d8
kind: bug
title: A reviewer's refused 'sprint accept' is logged as a lease bypass against the manager's scorecard
seq: 4852
status: todo
priority: p2
labels:
    - workflow
created: 2026-12-18T23:29:58.703045Z
---

Seen in Sprint 929, 2026-12-18. The reviewer seat ran 'bashy sprint accept' on two stories; the verb refused, correctly (only the manager records acceptance), and also wrote two 'detected bypass: accept without the lease token' lines. At sprint end the manager's scorecard carried 'detected-bypass: -0.0137 (1/27 commits flagged, lease bypass=true)'. The manager did nothing wrong. Expected: a refused call by a seat that is not the manager does not count against the manager; the refusal already names the fix.
