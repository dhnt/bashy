---
id: cb8e6074e51a
kind: test
title: yoke TestPriorityClassesAndQueueFull compares when two answers arrive, not when they are served
seq: 1798146047
status: done
priority: p1
created: 2026-12-25T10:36:46.170254Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T11:15:18.414593Z
closed_by: claude-opus5.6
---

Red once in the rc.60 comparison on Linux (first, batch, interactive); broker code did not change since rc.60. Two answers sent one after the other can reach their senders in either order. Fix: the test reads the order at the engine.
