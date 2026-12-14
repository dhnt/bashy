---
id: 3351ca2bb3c7
kind: enhancement
title: 'feed: out of hidden, with its MCP tool'
seq: 4399
status: todo
priority: p2
labels:
    - social
created: 2026-12-14T15:55:00.001381Z
---

Found by the 2026-12-14 survey, docs/research-social-agentic-experience.md. Backlog; not part of Sprint 866.
bashy feed (yoke/pkg/feed/) is hidden and experimental and has no MCP tool, so an assistant that reaches bashy over MCP cannot post, follow or read a signed feed. One implementation: the CLI verbs with --json, MCP with them. No ranking, likes or reposts.
