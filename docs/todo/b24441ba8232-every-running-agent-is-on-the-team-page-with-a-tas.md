---
id: b24441ba8232
kind: bug
title: Every running agent is on the Team page, with a task and a boss
seq: 1798146420
status: todo
priority: p1
created: 2026-12-31T09:56:21.055988Z
sprint: 1014
sprint_id: 62396cc3-9ec8-552e-bb1c-57757e6eb251
sprint_title: 'Set up the team on a computer: who does what, by level'
---

Owner's rule, repeated 2026-12-31: all agents are in the chain of command and work on a task for a sprint manager, the steward or the personal assistant; an agent with a sprint story reports to that sprint's manager.

Found on a live check with the new boss rule (yoke 34ec9b58), which gives a boss to every listed agent:
1. A session opened in a terminal by an assistant that is no registered member was in no team list at all, although it worked on sprint stories.
2. A sprint's manager whose session holds no seat for it is shown as a worker of whoever started it.
3. A job for a sprint whose --task names no 'Sprint #N' reports to its starter, not to the sprint's manager.
4. A session without a recorded task says nothing about it.

Wanted (smallest change, contract case first): the first is listed under the steward, or under the sprint's manager once it works on a story; an agent that is given a story carries the story's sprint without anybody writing it into --task; an agent without a task is marked 'no task' for its boss, not for the owner. Belongs to 1e3279665e1b (one boss rule); related 47512432 (managers run in a session that takes messages).
