---
id: 20b096c314ef
kind: test
title: AgentPTY 9/9 — Verify integrations and cross-platform regression coverage
seq: 4996
status: todo
priority: p3
labels:
    - agentpty
created: 2026-12-21T18:38:01.009947Z
---

Backlog from Sprint 951 on 2026-12-23. Each MVP story carries its own tests; this matrix belongs with the wider rollout.

## Original scope (background only)

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 1–8. Exercise chat, weave, meet, coach, foreman, steward, DKS, fleet shortcuts and managed vi on Unix PTY and Windows ConPTY. Verify capabilities for pipe-only and older wrappers. Record exact revisions, screen and keyboard evidence, resource overhead, reconnect, revocation, and existing CLI, DKS, dialog and supervision regression results. Run applicable surface and agent-identity judges.
