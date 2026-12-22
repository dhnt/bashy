---
id: 2f0895480e03
kind: bug
title: Isolate the daemon lifecycle readiness timeout under load
seq: 5051
status: todo
priority: p2
created: 2026-12-22T11:16:16.885702Z
sprint: 385
sprint_id: ba7c814a-ff9a-52db-bc79-f24b804f94ff
sprint_title: Official POSIX certification preparation
---

Provisional venue classification. On outpost 0360ad18 with the yoke be70572a pins subsequently published at 7b66f0f, TestE2E_DaemonLifecycle passed in the short fb_archives suite with TTY. Headless cmd/outpost during concurrent builds failed at e2e_test.go:256 after the 8 second health check deadline with empty daemon output. No early exit observed. The evidence does not isolate scheduling from a product delay. No third invocation. Compare timing on an idle test lane.
