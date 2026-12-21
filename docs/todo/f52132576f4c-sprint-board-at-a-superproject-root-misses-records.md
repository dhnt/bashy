---
id: f52132576f4c
kind: bug
title: Sprint board at a superproject root misses records in direct submodules
seq: 4969
status: done
priority: p1
labels:
    - sprint
created: 2026-12-21T12:41:49.63811Z
closed: 2026-12-21T12:46:48.135411Z
---

At the umbrella root the board missed open Sprint 651 until run inside Yoke. Root cause verified: sprintRecordRoots returns only the surrounding checkout when one exists. It never reads the direct paths declared in .gitmodules, so the board cannot see records under their docs/sprint folders. Include those folders with a one-level filesystem read, skipping absent checkouts, without changing adoption or write rules.

## Resolution

Yoke 69dd4418 reads the checkout's .gitmodules once and includes direct submodules with a docs/sprint directory. Missing paths and non-directories are skipped. Card adoption and record writes are unchanged. The supervisor accepted the fix after vet, all seven sprint-record tests and the full pkg/weave suite passed.
