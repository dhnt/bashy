---
id: d914959c61f3
kind: bug
title: Tray shows an entry twice when tray.yaml names a built-in page
seq: 1798146053
status: todo
priority: p3
labels:
    - app
created: 2026-12-25T16:35:57.759028Z
---

Reported by the owner after the update to v1.0.0-rc.61: Today is twice in the tray menu. tray.yaml had an entry for the Today page from before the tray had it built in. Expected: an entry whose address is the same as a built-in item is skipped. Restarting the tray command also leaves its helper process running, so a second icon appears; stopping the command should stop the helper.
