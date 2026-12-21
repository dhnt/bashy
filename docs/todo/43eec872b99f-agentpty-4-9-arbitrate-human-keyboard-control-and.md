---
id: 43eec872b99f
kind: feature
title: AgentPTY 4/9 — Arbitrate human keyboard control and agent steering
seq: 4991
status: todo
labels:
    - agentpty
created: 2026-12-21T18:37:59.734358Z
sprint: 951
sprint_id: 3911abbb-b2b8-5284-a145-21b18c4482db
sprint_title: AgentPTY — Runtime terminal attachment, human intervention and remote browser access
---

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 2. Default to watch. Separate authorized instructions from exclusive raw input and resize. Support explicit handoff, local reclaim and release on disconnect. Hold automated input during control without bypassing approval gates. Test simultaneous clients, controller loss, stale input, queued automation and uninterrupted watchdogs.
