---
id: cf2aab126445
kind: feature
title: AgentPTY 8/9 — Provide MCP discovery and human attachment links
seq: 4995
status: todo
priority: p3
labels:
    - agentpty
created: 2026-12-21T18:38:00.753839Z
---

Backlog from Sprint 951 on 2026-12-23. Needs remote browser access first.

## Original scope (background only)

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 5, 7. Expose session_list, session_inspect, session_attach, session_steer, session_interrupt, session_detach and session_revoke under existing permissions. Return an authenticated browser link without bearer credentials. Test owner flow and denied escalation, verify no raw terminal stream goes through MCP and run the agent-identity judge.
