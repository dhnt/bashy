---
id: 76a005ffd8e2
kind: feature
title: AgentPTY 2/9 — Attach to live Unix PTY and Windows ConPTY sessions
seq: 4989
status: todo
priority: p3
labels:
    - agentpty
created: 2026-12-21T18:37:59.220716Z
---

Backlog from Sprint 951 on 2026-12-23. The MVP uses the existing control channel and capture instead of a new attachment endpoint.

## Original scope (background only)

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 1. Expose an optional attachment endpoint in agentpty.Run on both backends through protected local IPC. Publish instance identity, geometry and supported operations in room. Tap ordered bytes before filtering while preserving redaction boundaries, supervision and dialog handling. Test foreground and captured sessions with no log, wrapper loss, reused IDs and detach without relaunch.
