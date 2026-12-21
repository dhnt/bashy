---
id: 691b56ef6578
kind: bug
title: ps -p PID exits 0 when the pid does not exist; procps and BSD ps exit 1
seq: 5000
status: todo
priority: p1
labels:
    - coreutils
reporter: claude-2de4b155
created: 2026-12-21T19:04:48.901944Z
---

Found 2026-12-21 (Sprint 385, kit local-tools test under bashy). The POSIX harness kit decides whether a state-lock holder is alive with 'ps -p PID >/dev/null'. Under bashy a dead pid reads as alive, so a stale lock is never reclaimed; that fails safe (the run stops with the state locked) but needs a person. Expected: exit 1 and only the header line when no listed pid exists (procps; POSIX says ps writes nothing for unmatched -p). Test: ps -p of a reaped child's pid exits 1.
