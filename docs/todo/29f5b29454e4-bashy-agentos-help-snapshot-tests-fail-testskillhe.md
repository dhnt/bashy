---
id: 29f5b29454e4
kind: bug
title: 'bashy agentos: help snapshot tests fail (TestSkillHelpClassicSnapshots sprint and weave, TestSkillHelpMCP)'
seq: 4483
status: done
priority: p1
labels:
    - test
reporter: claude-fable5.2
created: 2026-12-15T15:00:43.820407Z
closed: 2026-12-18T18:34:43.627618Z
---

Seen 2026-12-15 on the dev box reviewing Sprint 881. Fails at bashy 8b443e42 under the umbrella go.work, and also with GOWORK=off in a clean worktree at 2defc3fe (pre-881) and at 93d1bca7 (pre-879), so Sprints 879 to 881 did not cause it. Messages: 'human classic sprint changed', 'human classic weave changed', 'MCP object differs'. Not bisected further; a likely cause, unverified, is a help text change in yoke sprint or weave (for example the handoff --yolo flag of Sprint 877) without regenerating the snapshots. Find the commit that changed the help, then regenerate the snapshots or fix the help, whichever the cause shows.
