---
id: b8e5ddbe8579
kind: task
title: 'P0 person-only: an owner delegation with AllowRisk lets the delegate agent allow a person-only request (ask delegation covers)'
seq: 4620
status: todo
priority: p1
created: 2026-12-16T04:04:42.62549Z
---

Backlog since 2026-12-23: waits for the design in Sprint 966 (5866b8bac32f); built in the sprint that follows it.

Triage 2026-12-23: stays in 910; settle with 5866b8bac32f. Today it needs the owner to allow it explicitly, and the paid-work demo uses exactly that with fakes.

## Original text

From Codex partial review of 40a3614d (finding 1b). yoke pkg/ask/need.go Delegation.covers admits risk tags listed in AllowRisk (e.g. deploy), so the delegate agent allows a deploy request; shown by pkg/ask/chain_test.go ~153. Blocks person-only acceptance of 6571a4450693. Owner-configured semantics preserved pending conductor review; decide whether AllowRisk may cover person-only tags.
