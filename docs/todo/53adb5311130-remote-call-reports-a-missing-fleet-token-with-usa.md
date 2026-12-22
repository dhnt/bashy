---
id: 53adb5311130
kind: bug
title: Remote call reports a missing fleet token with usage but no recovery command
seq: 5028
status: todo
priority: p1
created: 2026-12-22T10:26:34.153291Z
sprint: 955
sprint_id: b143bdd9-fa57-5553-a8a8-3dcdd43059f4
sprint_title: 'Reach any app or tool across outposts, owners and vendors: one reference, one gate, the view where the person is'
---

Reported during the first Sprint 955 walk attempt from a second outpost under the same owner. With BASHY_FLEET_TOKEN absent, run `bashy remote call HOST todo --definition` where HOST is the serving outpost. The caller sees “remote call needs BASHY_FLEET_TOKEN” and usage, with no explanation of the credential requirement or next command. The serving outpost had no todo or sprint offer and the caller had no mounts. Those are separate observations. The attempt stopped before offer resolution could be verified.

Follow the rule that every error says how to fix it. Explain what the caller needs and why, then give a concrete, valid next command for the current setup. Avoid exposing secrets or asking the person to paste an account bearer. Cover this failure in an unattended sandbox regression test. Related walk #5025 (49bf9b2037c1).
