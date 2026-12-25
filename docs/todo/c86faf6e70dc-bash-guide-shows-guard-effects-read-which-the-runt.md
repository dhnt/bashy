---
id: c86faf6e70dc
kind: bug
title: Bash# guide shows @guard(effects:"read"), which the runtime refuses as an unknown effect
seq: 1798146042
status: todo
priority: p2
reporter: claude-opus5.6
created: 2026-12-25T07:07:32.609251Z
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
---

Seen 2026-12-24: @guard(effects:"read") gives BASHPP-EDECO-NATIVE: unknown effect "effects:read"; with a space after the colon, @guard(effects: "read"), it works, and so do @guard("read") and @guard(read). bashsharp/docs/bashsharp-for-agents.md shows the form without the space. Done when both spellings work or the message names the right one, the guide shows a form that works, and a test covers it.
