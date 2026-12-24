---
id: 2357e7a78c25
kind: bug
title: Interpreter compatibility for shell identity variables
seq: 5209
status: todo
priority: p2
labels:
    - sh
created: 2026-12-24T15:53:31.347781Z
---

Compare UID and EUID handling with the pinned GNU Bash 5.3 comparator through the dag.md targets. Check TestRunnerRun in both clean and inherited environments. The difference also occurs at engine 02725b6 and predates Sprint 973.
