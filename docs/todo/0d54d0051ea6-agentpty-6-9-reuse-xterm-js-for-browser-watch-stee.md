---
id: 0d54d0051ea6
kind: feature
title: AgentPTY 6/9 — Reuse xterm.js for browser watch, steering and takeover
seq: 4993
status: todo
priority: p2
labels:
    - agentpty
created: 2026-12-21T18:38:00.244116Z
---

Backlog from Sprint 951 on 2026-12-23. Next step after the MVP: the dashboard already shows and steers sessions; this adds the keyboard.

## Original scope (background only)

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 3, 4, 5. Build one terminal component for desktop and mobile, connect it to the existing instance, and add local attach --web. Keep existing console routes compatible. Verify full-screen vi, keyboard input, interrupt, geometry, two viewers, refresh and reconnect in watch mode without spawning a second process. Include the agent-identity judge for front-door changes.
