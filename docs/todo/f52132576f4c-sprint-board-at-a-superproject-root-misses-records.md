---
id: f52132576f4c
kind: bug
title: Sprint board at a superproject root misses records in direct submodules
seq: 4969
status: todo
priority: p1
labels:
    - sprint
created: 2026-12-21T12:41:49.63811Z
---

At the umbrella root the board missed open Sprint 651 until run inside Yoke. Root cause verified: sprintRecordRoots returns only the surrounding checkout when one exists. It never reads the direct paths declared in .gitmodules, so the board cannot see records under their docs/sprint folders. Include those folders with a one-level filesystem read, skipping absent checkouts, without changing adoption or write rules.
