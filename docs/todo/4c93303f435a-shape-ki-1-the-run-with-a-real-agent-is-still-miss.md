---
id: 4c93303f435a
kind: test
title: 'Shape KI-1: the run with a real agent is still missing; needs codex signed in on the Linux test machine'
seq: 5215
status: todo
priority: p2
labels:
    - shaping
reporter: claude-44adbcd5
created: 2026-12-24T18:16:51.933538Z
---

371212ab5203 brought the opt-in (GROUP_SHAPING_REAL_AGENT=1) but every recorded run used the stub: the Linux test machine has the codex program and no sign-in. Known issue KI-1 in shapeware/shape/CONTRACT.md stays open. Needs the owner's sign-in there once, then one run on the subscription, no paid credits.
