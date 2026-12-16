---
id: b8e5ddbe8579
kind: task
title: 'P0 person-only: an owner delegation with AllowRisk lets the delegate agent allow a person-only request (ask delegation covers)'
seq: 4620
status: todo
priority: p0
created: 2026-12-16T04:04:42.62549Z
sprint: 910
sprint_id: 614fac95-0ab6-56c3-8c5d-0053e8a6a61e
sprint_title: 'One-tap approval for the person: on the machine now, from a phone next'
---

From Codex partial review of 40a3614d (finding 1b). yoke pkg/ask/need.go Delegation.covers admits risk tags listed in AllowRisk (e.g. deploy), so the delegate agent allows a deploy request; shown by pkg/ask/chain_test.go ~153. Blocks person-only acceptance of 6571a4450693. Owner-configured semantics preserved pending conductor review; decide whether AllowRisk may cover person-only tags.
