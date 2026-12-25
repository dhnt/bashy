---
id: b6a19b538a68
kind: bug
title: 'yoke dblifecycle: stop right after another request is refused as busy, although nobody is using the session'
seq: 5221
status: done
priority: p3
labels:
    - yoke
    - db
reporter: claude-fc54dc6e
created: 2026-12-24T18:47:25.640228Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T07:15:19.811549Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-25T07:15:19.140801Z
---

Seen in the rc.60 name-by-name comparison (Sprint 973) under full load on the gate host, once each: TestPersistentOwnerRestartAndMemoryOwnerLoss and TestPersistentAliasCannotBypassOwnerHold (pkg/dblifecycle). Both passed in the census.

Cause, read in the code: the stop request in pkg/dblifecycle/owner.go refuses when o.active > 1. A request that has already sent its answer is still counted until its handler returns, so a client that gets an answer and at once sends stop can be told "session has active requests", with nothing really running. The refusal is retryable and loses no data. The window is old, not made by rc.60, and needs a loaded machine.

Done when: a request no longer counts once its answer is sent (or stop waits a short, bounded time for finishing requests); a test holds the handler in that window and stop still succeeds; a request that is really running still refuses stop.

2026-12-24: both tests failed again in the rc.60 comparison run on Linux, under load.
