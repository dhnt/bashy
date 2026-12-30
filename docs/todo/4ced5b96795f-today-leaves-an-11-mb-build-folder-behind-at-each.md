---
id: 4ced5b96795f
kind: bug
title: Today leaves an 11 MB build folder behind at each stopped refresh
seq: 1798146129
status: done
priority: p0
labels:
    - disk
created: 2026-12-27T08:37:47.30139Z
assignee: claude-opus5.6
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
closed: 2026-12-29T18:14:21.002209Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T18:02:19.057183Z
---

See docs/plan-bashy-fits-a-small-computer.md, story 1. Root cause: bash polyglot/go.go RunProgram compiles the apps script's Go block on every run, with TMPDIR set to the page's data folder by yoke pkg/shape/contain; a stopped run never removes Go's work folder. 10,213 folders, 112 GB in five days. Compile once per source, module files and Go version; keep the work folder in bashy's own temp root. Proof: 200 refreshes, half stopped, no new folder, one compile.

Owner 2026-12-27: moved from the shelved Sprint 992 to Sprint 993, for v1.0.0. Only this leak; the wider clean-up stays shelved.

2026-12-28: moved to Sprint 996 as p0. Count that day on one computer: 1,465 folders, 16 GB. Two unfinished repairs of the same code exist, neither reviewed: one saved as repairs/bash-build-folders.patch in the private hand-off folder keep-991-993-2026-12-28 (base bash 0672f3f), one in another session's work copy (disk-leak), which also cleans old folders. Compare, keep one.
