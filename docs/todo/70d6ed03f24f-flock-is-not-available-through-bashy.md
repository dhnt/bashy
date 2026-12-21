---
id: 70d6ed03f24f
kind: feature
title: flock is not available through bashy
seq: 4984
status: todo
priority: p1
labels:
    - bashy
created: 2026-12-21T14:55:19.633442Z
---

Checked 2026-12-21 (Sprint 385): `bashy flock` -> command not found. The POSIX harness kit uses flock only on the run host (formal scripts), not on the launching machine, so nothing is blocked. Register an adapter (bashy commands add flock) or an applet.
