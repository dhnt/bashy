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
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: bashy fixes itself from runtime evidence (L9 + L6)'
---

Stages derived from existing records (item, ask queue, weave run, PR lane, release pins): reported, queued, triage, waiting on a person, fixing, verifying, awaiting release, closed. ETA = median stage duration by kind x priority with sample count; 'no estimate' under 5 samples.
Acceptance: fixture store + timeline yields expected stages and ETAs; --json schema documented; no new store.
Design: docs/design-bashy-fabric.md
