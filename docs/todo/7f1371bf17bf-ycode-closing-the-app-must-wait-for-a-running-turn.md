---
id: 7f1371bf17bf
kind: bug
title: 'ycode: closing the app must wait for a running turn (tests lose the race on a busy machine)'
seq: 1798146128
status: todo
priority: p1
labels:
    - ycode
    - test
created: 2026-12-27T03:47:30.763023Z
---

Seen: pkg/ycodecli TestTUIResumeContinuesLivePause fails with 'TempDir RemoveAll cleanup: directory not empty'. Same family in earlier logs: TestTUIResumeFromFreshSessionOpensLatestSaved, TestWebAndTUIShareSessions, TestWebTurnVisibleToTUIAdapter.

Not a regression: repeated side by side, two runs each in three processes: base 11c0d418 fails in 2 of 3, the next pins (bcfb7205) in 3 of 3. Run alone it passes in 10 s.

Root cause (product): Harness.Close in pkg/ycode/harness.go returns nil at once. A turn runs in its own goroutine started by Run; each event is appended with an fsync, so on a busy machine the turn outlives the test's 20 s context. The stream then ends, the test returns, Close does not stop or wait for the turn, and the turn keeps writing under .bashy/ycode/harness while the folder is removed.

Fix: Close cancels the active runs and waits for their done channels, with a bound, and refuses new runs. Check who else calls Close while a turn should go on (a config reload in the TUI, the web server) before changing it. Red first: start a turn with a provider that blocks, Close, then assert that nothing is written after Close returns. Fix this before the next release.
