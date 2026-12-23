---
id: eda117a63d1a
kind: feature
title: AgentPTY 1/9 — Share attachment lifecycle and replay with DKS
seq: 4988
status: todo
priority: p3
labels:
    - agentpty
created: 2026-12-21T18:37:36.02244Z
---

Backlog from Sprint 951 on 2026-12-23. Share code with DKS when a second user of it needs a change; the MVP does not.

## Original scope (background only)

Plan in docs/plan-agentpty-runtime-attach.md. No prerequisite. In yoke, isolate the reusable parts of dagrun.Hub and dagrun/attach behind a small Go API for ordered output, read-only subscriptions, controller handoff, offset replay, detach, exit and loss. Keep DKS storage and compatibility in DKS. Verify two viewers and one controller, replay racing with output, disconnect without child exit, stale attachment cleanup and existing DKS wire and client tests.
