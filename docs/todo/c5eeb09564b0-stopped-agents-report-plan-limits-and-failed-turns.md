---
id: c5eeb09564b0
kind: bug
title: 'stopped agents: report plan limits and failed turns for codex, claude and agy too'
seq: 5145
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T02:08:49.227741Z
---

Sprint 970 (c4e81f7a2d06) reports a stopped agent to its supervisor from the vendor's own records for ZCode and Muse. Codex, Claude Code and agy have only the still-screen fallback, and its layout (a failed-turn row followed by "Press Enter to retry") is not a recorded screen of any of them. In practice a plan limit or a failed turn in those three is still reported to nobody.

Expected: the same record, notice and steer rules (chain-of-command A-84 to A-88) for Codex, Claude Code and agy, from their session records or a documented hook, with a recorded and redacted sample of each vendor's limit and failure first. Bind to the launched process only. Unknown format: fall back, never report.

Must not: read or post message text, answer a prompt, change model, key or billing.
