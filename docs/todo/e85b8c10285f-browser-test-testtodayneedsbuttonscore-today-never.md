---
id: e85b8c10285f
kind: test
title: 'Browser test TestTodayNeedsButtonsCore: Today never becomes ready, once in 18 runs under load'
seq: 1798146265
status: todo
priority: p2
labels:
    - today
created: 2026-12-29T15:28:51.429131Z
---

Seen 2026-12-29 on macOS, yoke cf1db649 plus Sprint 999's fixes, with three copies of a test group at once: today_frame_dom_test.go:685 'today frame not ready: context deadline exceeded' after 90 s; 17 other runs passed. TestDOMLauncherSlowAppShowsSpinnerThenOpens timed out the same way once under load the same day. Cause open: find first whether the browser or the page hangs.
