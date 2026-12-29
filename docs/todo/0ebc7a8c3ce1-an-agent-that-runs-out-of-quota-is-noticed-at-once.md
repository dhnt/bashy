---
id: 0ebc7a8c3ce1
kind: feature
title: An agent that runs out of quota is noticed at once, and its work goes to another agent
seq: 1798146222
status: todo
priority: p0
created: 2026-12-28T13:18:43.106166Z
sprint: 994
sprint_id: db5390f0-6e40-5d4e-a0bb-8835971d019d
sprint_title: Agent workforce orchestration, supervision and collaboration gaps
---

Owner, 2026-12-28: bashy needs to detect this case and reassign.

Seen that day: the manager of a sprint reached the usage limit of its provider (HTTP 429, with a reset time in its log). Its session stayed open and looked alive, its lease stayed fresh, and messages to it were queued. Nobody was told; it was found by reading the log.

Today: background runs are covered (yoke pkg/weave/weave_throttle.go reads the end of the log, the reset time and sets a pause for the tool). Live sessions from the pool, managers above all, are not. fleet pool ls and sprint show do not say it, and most quota readings are unknown.

Wanted:
1. The same reader watches live sessions. The state is 'out of quota until TIME', shown in fleet pool ls, sprint show, Team and Today, and a message goes to the manager, or to the supervisor when it is the manager.
2. One rule decides: reset soon (starting value 30 minutes): wait, and wake the agent at the reset. Later: hand on.
3. Hand on: save the open work and the board's facts, end the old lease, choose another member of the needed band with quota on another account, give it the brief. Two agents never hold one story. The old agent, when it wakes, is told that the story has moved.
4. What the owner allowed for one named member, such as unattended tool use, does not pass to the next one. bashy asks, or takes a member who already has it.
5. Nobody is free: say so once, with the earliest reset time.

Not a trigger: a text that only quotes such an error, one failed call that works when repeated, a tool that reports nothing (unknown).

Accept, with fake agents and a fake clock: each of the five points; a manager and a worker; a false alarm changes nothing; the work of the old agent is complete at the new one.

Related: 74c3aa3d3254 (the steward acts on stalls), b78be10f4c50 (restart a manager with a fresh session), d2469aa1 (quota measured for each account).
