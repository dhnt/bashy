---
id: 3563adba5033
kind: bug
title: 'approve delegate: accepted and shown active, but it can never answer a request'
seq: 5152
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T03:50:11.335434Z
---

Seen 2026-12-23. The owner asked their attended session to approve all Needs-you items and set a delegation to it by its session name. `approve delegate` answered "active kinds=all sprints=all". Every `approve allow` (11 of 11) was then refused: "claude is not liqiang's delegate for this request".
Cause (yoke pkg/ask/need.go, checkNeedDecider), two independent reasons:
1. A request raised through the team chain carries RequestRoute, and that branch returns before the delegation is read. With steward and assistant vacant it lands on the owner, so a later delegation changes nothing.
2. The caller resolves to its tool name ("claude"), not the session name the delegation was given.
The refusal then offers only the assistant seat and never says the active delegation does not apply.
Wanted: one assertion per case in the approval contract; an active delegation that covers a waiting request answers it, or `approve delegate` says at once that it will not and names the route that works. Match the session name as other verbs do. Keep: risk tags stay with the person, and no agent decides its own request (that check compares the tool name with the session name too, so confirm it refuses an attended session's own request).
Related: dc3991348bc0, 082b2374558c.

Update 2026-12-23, 21:20: the two causes are separate. Requests raised AFTER the delegation are routed to it: four new ones showed "state delegated, link steward (claude-44adbcd5)" and the delegate was told "Approval waiting". The delegate's answer was still refused, because the caller resolves to "claude". So bashy hands a request to a session and then does not recognise that session. The name match is the first thing to fix. Test: delegate to an attended session by its session name, raise a request from another session, answer it.

The assistant seat gave no way out either: `bashy team take assistant --on-instruction` refuses a session opened through bashy, and its fix (`bashy team chain`) lists only vacant seats.
