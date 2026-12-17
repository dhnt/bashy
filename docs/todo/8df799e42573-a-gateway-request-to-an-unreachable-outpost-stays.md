---
id: 8df799e42573
kind: bug
title: A gateway request to an unreachable outpost stays queued with no end and no fix (Waiting for the outpost conductor)
seq: 4756
status: todo
priority: p1
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-17T16:48:58.856642Z
---

Found by Sprint 916 R1, 2026-12-17, from dots in the browser, row ST1. 'bashy steward status' for two of the four paired hosts answered {"route":"pull","state":"queued","text":"Waiting for the outpost conductor."} and was still queued nine minutes later, while 'today' reported 3 of 4 machines online and 'hosts' reports every host as status paired with workers unknown. The person cannot tell an offline host from a slow one, and the message names no fix. Wanted: the queued reply says whether the outpost is connected and since when, expires with a clear result, and names the next step. Record: docs/sprint-916-remote-steering-record.md.
