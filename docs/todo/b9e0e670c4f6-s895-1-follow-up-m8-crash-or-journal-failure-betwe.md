---
id: b9e0e670c4f6
kind: bug
title: 'S895.1 follow-up M8: crash or journal failure between the replacement save and the reassign entry leaves a durable replacement with no reassign record'
seq: 4563
status: todo
priority: p1
created: 2026-12-15T20:22:52.118021Z
sprint: 902
sprint_id: 8586785d-6077-51a8-b301-870fa0ab49c9
sprint_title: 'Work flows at the speed an outpost can verify: flow settings with shipped defaults'
---

Re-review of ee4d8395 (supervise_progress.go:369, :391): write the reassign intent to the journal before the lease and the outcome after, or replay a missing entry on the next tick from saved watch state.
