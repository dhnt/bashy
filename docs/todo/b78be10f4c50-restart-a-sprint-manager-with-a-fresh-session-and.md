---
id: b78be10f4c50
kind: feature
title: Restart a sprint manager with a fresh session and lose nothing
seq: 1798146183
status: todo
priority: p1
labels:
    - agents
created: 2026-12-27T18:59:03.973815Z
sprint: 993
sprint_id: 5fca3775-c6dd-5fc2-a19b-94f869f1d394
sprint_title: Today and long-running agents
depends:
    - a10fb01d8d69
---

Step 3 of 83b91f83240d (owner go 2026-12-27).
`bashy sprint refresh N [--to AGENT]`: ask for a short note, add the board's facts word for word, check it, stop the old session, prove it stopped, start the new one, hand over with a new lease token. Reuses the path that restarts a hung manager.
bashy proposes the same or another agent by band and quota; the supervisor decides. A chosen supervisor is held to the same top band by hand as when bashy picks one.
Checks before the old session ends (plain code): note newer than the request and for this sprint; its lists of stories, runs, claims, questions and directives equal a fresh read of the board; unsaved work listed; secrets redacted; a replacement can start.
Accept, with fake agents: same agent and another agent; a worker submits during the gap and nothing is lost; the deadline is unchanged; an unanswered question survives; the old token is refused; a failed stop starts nobody; a failed start brings the old agent back or raises an alarm. Native Windows: a clear refusal.
