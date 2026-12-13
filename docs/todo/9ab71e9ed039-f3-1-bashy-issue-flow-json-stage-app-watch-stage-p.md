---
id: 9ab71e9ed039
kind: task
title: 'F3.1 ''bashy issue flow [--json] [--stage] [--app] [--watch]'': stage per open item, counts, oldest age, stuck, next command, ETA'
seq: 4229
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-13T08:28:37.069873Z
sprint: 854
sprint_id: d32efa4a-aa2d-5013-9c42-aff01573fc1c
sprint_title: 'Issue flow: stages, trace, ETA, parity, minimal view (F3)'
---

Stages derived from existing records (item, ask queue, weave run, PR lane, release pins): reported, queued, triage, waiting on a person, fixing, verifying, awaiting release, closed. ETA = median stage duration by kind x priority with sample count; 'no estimate' under 5 samples.
Acceptance: fixture store + timeline yields expected stages and ETAs; --json schema documented; no new store.
Design: docs/design-bashy-fabric.md
