---
id: 10e918f40636
kind: bug
title: Steward tests write the real machine-wide steward entry
seq: 5225
status: todo
priority: p1
labels:
    - test
reporter: claude-44adbcd5
created: 2026-12-24T19:13:18.127651Z
---

Found by claude-7249fcad 2026-12-24. The seat registry is rooted in the account home, not in HOME or BASHY_STEWARD_DIR, by design. hermeticStewardEnv (bashy internal/agentos/steward_test.go) only sets BASHY_STEWARD_DIR, so the first test that opens the store on a machine with no binding binds the real seat to its temp folder; afterwards bashy steward status fails for good (here since 2026-12-21, TestStewardWindowStopPostsOutcome). Fix in the test helper: inject a registry root for tests; one test that the real registry is untouched. Machine repair after the release: the old store is gone, so set the stale registry entry aside and let the next open rebind.
