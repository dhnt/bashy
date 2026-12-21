---
id: 3cf7449ea461
kind: feature
title: AgentPTY 3/9 — Synchronize terminal screens and bound replay
seq: 4990
status: todo
labels:
    - agentpty
created: 2026-12-21T18:37:59.478956Z
sprint: 951
sprint_id: 3911abbb-b2b8-5284-a145-21b18c4482db
sprint_title: AgentPTY — Runtime terminal attachment, human intervention and remote browser access
---

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 2. Evaluate a Go VT emulator against real TUIs. Build consistent screen snapshots with ordered deltas, geometry, cursor, attributes, alternate screens and input modes. Bound history and subscriber queues. Verify long output, reconnect across a resize, split escape sequences and a slow viewer without stalling the worker. Ensure one terminal query responder.
