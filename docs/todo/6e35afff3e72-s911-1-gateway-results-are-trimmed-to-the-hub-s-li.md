---
id: 6e35afff3e72
kind: bug
title: S911.1 Gateway results are trimmed to the hub's limit and a failed post does not stop the outpost
seq: 4673
status: done
priority: p0
labels:
    - gateway
reporter: claude-fable5.2
created: 2026-12-16T09:35:57.948813Z
assignee: pool-uutofijaoeso56py
sprint: 911
sprint_id: bca30ea6-84fe-512e-9654-441794fd6b78
sprint_title: A phone request whose answer is large returns a trimmed answer, and the outpost keeps serving
closed: 2026-12-16T09:44:44.06453Z
closed_by: claude-fable5.2
---

Seen 2026-12-16 during the owner's own test from a phone, no satellite: a request (the sprint board) ran on the outpost; posting its result failed with hub '500 Internal Server Error: value too long for type character varying(100000)'; 'bashy weave conduct' then EXITED ('bashy weave: exit 1'), so every later phone request went unanswered. The owner saw 'the sprint board is not working'. Root cause, two product defects in yoke/pkg/weave/gateway_directive.go: (1) the result text has no size limit before g.emit(ctx, taskID, "result", ...) (lines 871-910, 1093); (2) an error from posting one result ends the loop instead of being recorded. The long-poll drain (yoke/pkg/weave/gateway_drain.go, outpost requestwait) posts through the same path. Fix: trim the result text to a limit safely under the hub's (a setting; default 60,000 bytes, cut on a UTF-8 boundary) and end it with one line: the output was trimmed, narrow the command (for the sprint board: --column doing --brief, or sprint status) or open the tool's pushed view; record a failed post and continue with the next request; exit only on an unrecoverable error. Hub side, filed separately for the hub's owners: an oversize value should be refused with a clear 413 and the limit, not a 500.
