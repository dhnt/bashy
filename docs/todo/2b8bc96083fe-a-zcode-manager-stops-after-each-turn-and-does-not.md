---
id: 2b8bc96083fe
kind: bug
title: A zcode manager stops after each turn and does not continue the sprint on its own
seq: 4889
status: todo
priority: p2
reporter: qiangli
created: 2026-12-19T15:03:44.712895Z
points: 2
parent: 98feb7a7a2bb
---

Seen on Sprint 933 (2026-12-19) with a zcode seat on glm-5.3 as sprint manager: after the handoff it sat idle for six minutes until the supervisor sent a message, and after accepting its first story it sat idle for 39 minutes with two stories left. Each time it had finished a turn and was waiting for input. agy and muse seats given the same kind of brief on Sprints 931 and 932 ran to the end without a prompt.

Root cause not identified. To check first, read-only: whether the handoff brief reaches a zcode session as its first prompt or only as a message it must read; whether zcode's steer mode ends the turn after one task where the other tools continue; whether the sprint drive loop is expected to wake an idle manager and did not.

Until fixed, a supervisor using a zcode manager must send a message after each accepted story.
