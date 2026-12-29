---
id: b78be10f4c50
kind: feature
title: Restart a sprint manager with a fresh session and lose nothing
seq: 1798146183
status: todo
priority: p2
labels:
    - agents
created: 2026-12-27T18:59:03.973815Z
depends:
    - a10fb01d8d69
---

Step 3 of 83b91f83240d (owner go 2026-12-27).
`bashy sprint refresh N [--to AGENT]`: ask for a short note, add the board's facts word for word, check it, stop the old session, prove it stopped, start the new one, hand over with a new lease token. Reuses the path that restarts a hung manager.
bashy proposes the same or another agent by band and quota; the supervisor decides. A chosen supervisor is held to the same top band by hand as when bashy picks one.
Checks before the old session ends (plain code): note newer than the request and for this sprint; its lists of stories, runs, claims, questions and directives equal a fresh read of the board; unsaved work listed; secrets redacted; a replacement can start.
Accept, with fake agents: same agent and another agent; a worker submits during the gap and nothing is lost; the deadline is unchanged; an unanswered question survives; the old token is refused; a failed stop starts nobody; a failed start brings the old agent back or raises an alarm. Native Windows: a clear refusal.

## When to restart (owner 2026-12-27: restart when it runs too long, no study first)
At the next finished story, once, when the first of these is true: the session is about 60% full; its conversation was shortened once; it has run 24 hours. At 85% ask for a checkpoint. The supervisor's existing watch sees it and the supervisor runs the command. A reading of `unknown` leaves the 24-hour rule. The limits are starting values in one place. A spent time budget never restarts anyone. No other quota available: say so and keep the current session.
Each restart writes one line: trigger, minutes until the new session's first useful action, tokens used to get there, work repeated, directives broken. That is the whole measurement (it replaces a4a0af3f3c81).
Accept, with a fake clock: 60% in mid-task does nothing; 60% at a finished story restarts once; 24 hours does the same; a spent budget never.

2026-12-28: to the backlog when Sprint 993 closed, p1 to p2. The plan stays docs/plan-today-and-long-running-agents.md.
