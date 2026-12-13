---
id: 038db12add90
kind: task
title: 'F0.1 mount bashy events: bus.NewEventsCmd is advertised but has no front door'
seq: 4221
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-13T08:28:28.698533Z
sprint: 852
sprint_id: 83c14f05-b39b-5255-be42-ddd94bf2261e
sprint_title: 'Fabric foundations: bashy events, show REF, one ref scheme (F0+F1)'
---

Problem: yoke/pkg/bus/events.go NewEventsCmd is documented (bus.go says the host mounts it at top level) but 'bashy events --help' is command-not-found. The room timeline is the fabric's one event log (D1), so agents need to read it.
Acceptance: bashy events [--json] [--type T] [--since] reads ~/.bashy/room/timeline.jsonl; MCP through the command tool; test asserts the verb resolves and filters.
Design: docs/design-bashy-fabric.md
