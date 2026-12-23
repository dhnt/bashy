---
id: 3cf7449ea461
kind: feature
title: AgentPTY 3/9 — Synchronize terminal screens and bound replay
seq: 4990
status: todo
priority: p3
labels:
    - agentpty
created: 2026-12-21T18:37:59.478956Z
---

Backlog from Sprint 951 on 2026-12-23. Do it if a program's own redraw proves not to be enough.

## Original scope (background only)

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 2. Evaluate a Go VT emulator against real TUIs. Build consistent screen snapshots with ordered deltas, geometry, cursor, attributes, alternate screens and input modes. Bound history and subscriber queues. Verify long output, reconnect across a resize, split escape sequences and a slow viewer without stalling the worker. Ensure one terminal query responder.
