---
id: eda117a63d1a
kind: feature
title: AgentPTY 1/9 — Share attachment lifecycle and replay with DKS
seq: 4988
status: todo
labels:
    - agentpty
created: 2026-12-21T18:37:36.02244Z
sprint: 951
sprint_id: 3911abbb-b2b8-5284-a145-21b18c4482db
sprint_title: AgentPTY — Runtime terminal attachment, human intervention and remote browser access
---

Plan in docs/plan-agentpty-runtime-attach.md. No prerequisite. In yoke, isolate the reusable parts of dagrun.Hub and dagrun/attach behind a small Go API for ordered output, read-only subscriptions, controller handoff, offset replay, detach, exit and loss. Keep DKS storage and compatibility in DKS. Verify two viewers and one controller, replay racing with output, disconnect without child exit, stale attachment cleanup and existing DKS wire and client tests.
