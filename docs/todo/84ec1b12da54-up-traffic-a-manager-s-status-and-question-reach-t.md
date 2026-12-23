---
id: 84ec1b12da54
kind: feature
title: 'Up-traffic: a manager''s status and question reach the supervisor''s host pushed, not polled'
seq: 5045
status: todo
priority: p2
labels:
    - supervision
created: 2026-12-22T10:59:56.827419Z
---

Backlog from Sprints 955 and 956 on 2026-12-23. `sprint session` and the rooms already carry questions between hosts; the end-to-end run proves the path.

## Original scope (background only)

Up-traffic: a manager's status change and question reach the supervisor's host pushed, not polled, through the existing rooms and chain of command (Sprint 846 fleet steering contract). Includes the blocked case: a manager whose question waits is visible as waiting, with the question, on the supervisor's host.
Derived from the retrospective (story 1):
- A manager's status is a record (the report's status line), pushed; long status does not have to fit a 1024-byte board message.
- A question for the owner can be addressed to the owner with the supervisor copied (bashy ask), instead of relayed by hand.
- A result the manager waits on but cannot observe (a gate-host run started by the supervisor) arrives as a pushed record.
- A story delivered by a manager shows as delivered on the supervisor's board (state synced back), not still todo.
- A direction that needs the owner's confirmation lands in the owner's queue.

Acceptance (added after the supervisor read the filing):
- A message carries a read state its sender can see (both managers got 'no read evidence' on every board post), and a message is not cut at the 1024-byte board cap, or the cap is stated in the error together with the pointer form (a short post that names the record).
- A managed session can raise a question for the OWNER through `bashy ask`, with its supervisor copied, by the chain of command, when the supervisor is unreachable.
