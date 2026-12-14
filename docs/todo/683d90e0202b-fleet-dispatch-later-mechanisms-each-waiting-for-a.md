---
id: 683d90e0202b
kind: enhancement
title: 'Fleet dispatch: later mechanisms, each waiting for a measured gap'
seq: 4420
status: todo
priority: p3
labels:
    - fleet
created: 2026-12-14T17:41:38.748912Z
---

Backlog from docs/design-fleet-dispatch.md (Sprint 870 design). Not part of Sprint 870.
One epic, nothing built on a guess: a scout handoff before escalation (a cheap model writes a verified handoff; research says the gain is the handoff); add-one, halve-on-throttle concurrency per account and host; several attempts in parallel for hard high-priority stories; file-set overlap in place of the flat repo cap; a serialized merge queue. Each is opened only when bashy resources utilization --history shows the gap.
