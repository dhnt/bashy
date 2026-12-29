---
id: 4c305bbe4e35
kind: bug
title: sprint end stops the manager's session although it already holds another sprint
seq: 1798146208
status: todo
priority: p2
created: 2026-12-28T12:23:30.929669Z
---

Seen 2026-12-28: a manager took a follow-up sprint, then ran sprint end on the old one. The command also stopped the manager's own session, so the follow-up sprint stood still with a stale lease. Done when sprint end leaves a session running that holds another live sprint, or says before it acts that the session will stop, with a test.
