---
id: a10fb01d8d69
kind: feature
title: Show how full each agent session is
seq: 1798146182
status: todo
priority: p2
labels:
    - agents
created: 2026-12-27T18:59:03.53358Z
---

Step 2 of 83b91f83240d (owner go 2026-12-27).
`bashy chat sessions --json` gets used tokens, the point where the tool shortens the conversation, how often it has done so, and the start time. Claude and Codex first; a tool that does not report it says `unknown`, never 0.
Root of the gap: a Claude reading is parsed today, but the set-up writes one file per account, so sessions overwrite each other.
Today and Team draw it through the shared kit, no new view code.
Accept: recorded samples give exact numbers; two sessions on one account keep their own; `unknown` for the rest.

2026-12-28: to the backlog when Sprint 993 closed, p1 to p2. The plan stays docs/plan-today-and-long-running-agents.md.
