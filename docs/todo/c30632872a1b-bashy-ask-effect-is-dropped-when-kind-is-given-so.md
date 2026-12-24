---
id: c30632872a1b
kind: bug
title: 'bashy ask: --effect is dropped when --kind is given, so the card cannot say what happens'
seq: 5170
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T06:55:53.869068Z
---

From the review of 0f9bac257239. The Needs-you card shows "Effect: ..." when a request declares one. A typed request (--kind approval, decision and so on) loses its --effect on the way, so in practice the line never shows and the person reads less than the agent said. Expected: the effect is stored for every kind and shown; a test from the command to the card.
