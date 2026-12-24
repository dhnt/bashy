---
id: 2b6041c4c989
kind: bug
title: service-door TestBrowserRodsRecordedFixtures fails on the gate lane, with different rows each time
seq: 5149
status: todo
priority: p2
labels:
    - test
reporter: claude-fc54dc6e
created: 2026-12-24T03:18:39.320698Z
---

Seen 2026-12-24 in the Sprint 969 gate on the Linux lane (Go 1.27.5, root, run beside other suites). Cause not looked at.

| Commit | Rows that failed |
|---|---|
| bashy 54a274ae (969) | image_create, animate_create |
| bashy 85c22a5e (base) | song_create, image_create, animate_create |

Each fails at `browser_rod_test.go:255` with `fixture run failed: code 1 outcome "error"`. The `_completed` rows passed in both runs. So it is older than 969, and the changing rows suggest timing or load; that is a guess, not a finding.

On a computer without ffprobe all six rows fail for another reason: `code 126 outcome "unavailable"`, `has=ffprobe: absent`. The test should skip there and say so.

First step: run each `_create` row alone and repeated on the lane, and make the failure print the rod's stderr. Today only the outcome is shown.
