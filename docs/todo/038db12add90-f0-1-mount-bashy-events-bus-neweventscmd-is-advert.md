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
---

Problem: yoke/pkg/bus/events.go NewEventsCmd is documented (bus.go says the host mounts it at top level) but 'bashy events --help' is command-not-found. The room timeline is the fabric's one event log (D1), so agents need to read it.
Acceptance: bashy events [--json] [--type T] [--since] reads ~/.bashy/room/timeline.jsonl; MCP through the command tool; test asserts the verb resolves and filters.
Design: docs/design-bashy-fabric.md
