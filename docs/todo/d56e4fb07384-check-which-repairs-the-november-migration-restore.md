---
id: d56e4fb07384
kind: task
title: Check which repairs the November migration restore removed and never got back
seq: 5202
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T10:22:15.413972Z
---

Found 2026-12-24 (claude-fc54dc6e, Sprint 973): the migration's baseline restore in yoke, 22a11d4d (2026-11-03), took out the repair of a browser test (f8e6876f); the test stayed red for seven weeks. The restore was deliberate: earlier fixes were to be preserved apart and brought back later. Some came back (pkg/dbobj/sqlite_transaction.go), others not: in yoke pkg/chat/acp_lifetime.go with its tests and pkg/agentpty/control_cancel_test.go are still missing.
The same kind of restore exists in sh 21e9dd7f, coreutils 44dd53a4, bashy f4add82e, ycode 5e1538ce and outpost 423ff41.
Work: per repository, list the commits that `git diff RESTORE^1 RESTORE` undid; for each say: came back, replaced by later work, still wanted, or not wanted, with the reason. Bring back only what is still wanted, one commit each, with its test. No bulk replay.
After the release of Sprint 973; no red test points to any of the others today.
