---
id: 40b0d0b3284c
kind: bug
title: Windows per-user outpost service registrations share a task name
seq: 1798146195
status: todo
priority: p1
labels:
    - windows
created: 2026-12-28T15:23:36.970499Z
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
---

outpost/cmd/outpost/service.go:40 sets windowsTask to the shared name outpost. The per-user install path in outpost/cmd/outpost/service_windows.go:50-102 registers and starts that task without a user-specific task name. On a shared Windows machine, per-user registrations therefore contend for one name. Use a separate registration for each user without modifying another user’s task.
