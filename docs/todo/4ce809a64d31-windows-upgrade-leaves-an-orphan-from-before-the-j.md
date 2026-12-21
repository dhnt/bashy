---
id: 4ce809a64d31
kind: bug
title: Windows upgrade leaves an orphan from before the job-object fix running (legacy bashy otel unit, parent gone)
seq: 5012
status: todo
priority: p2
labels:
    - windows
created: 2026-12-21T22:02:12.748041Z
---

rc.59 QA, Windows QA host, upgrade in place rc.57 -> rc.59 (fixed install.ps1, outpost running): a bashy.exe started 12-13 (rc.49 era, parent gone; it runs the flat checkout's optional/otel/otel.bsh) survives the upgrade and every later stop. It was orphaned before outpost put the monitor in a job object (80eb1f4c, outpost a8171a1), so neither the tree kill nor the job reaches it, and the installer does not sweep orphans that run the old binary from the install dir. It keeps the flat checkout's otel.bsh open, which can block a later source move. Classification: product gap (one-time legacy state on hosts that ran a pre-job build). Fix direction: at upgrade, list bashy.exe/outpost.exe processes whose image is in the install dir and whose parent chain is not the current init tree, and end them (or name them with the command that ends them). Proposed for rc.59: known limit.
