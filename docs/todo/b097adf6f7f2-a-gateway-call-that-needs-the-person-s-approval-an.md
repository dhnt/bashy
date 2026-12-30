---
id: b097adf6f7f2
kind: bug
title: 'A gateway call that needs the person''s approval answers with empty text: the assistant cannot say where to approve'
seq: 4755
status: todo
priority: p1
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-17T16:48:58.509469Z
sprint: 1010
sprint_id: 58ccd4b6-b2a6-5b84-b74c-de564c814745
sprint_title: The everyday path works from the person's own AI assistant
---

Found by Sprint 916 R1, 2026-12-17, from dots in the browser, rows SM8, PA5, PA6. 'bashy chat sessions', 'bashy approve allow ID --option yes' and 'bashy approve request --kind info ...' through run_tool each answered {"route":"pull","state":"needs-approval","task_id":"...","text":""}. The pending item shows on the host in 'bashy approve list' as a gateway approval, but the reply to the assistant names neither the request id nor where the person approves, so from a phone the person is stuck. Also to decide: listing live sessions is read-only, and raising a question for the owner is how an assistant asks; should either need an approval. Wanted: the needs-approval reply carries the cause, the request id and the place to approve (Needs-you link or the command). Record: docs/sprint-916-remote-steering-record.md.
