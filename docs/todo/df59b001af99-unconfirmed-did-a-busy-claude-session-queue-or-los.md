---
id: df59b001af99
kind: bug
title: 'UNCONFIRMED: Did a busy Claude session queue or lose /exit?'
seq: 5053
status: todo
priority: p1
created: 2026-12-22T11:20:48.16566Z
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
---

### Two possible explanations

1. The session queued `/exit` behind the active turn and handled it once the turn ended. A push claim was live at both remote attempts, other steers returned `queued`, and a new idle session exited promptly.
2. The wrapper or session adapter lost one or more exit requests. Only one command event appears in the timeline. Its origin is unknown, so the record cannot distinguish delayed delivery from a separate request.

Keep this investigation at p1. The owner reports that exit worked previously. A regression in the adapter change for an agent without `/exit` support remains an unverified hypothesis.

### First step — one controlled comparison before any fix

Use disposable Claude sessions. Send `bashy chat command SESSION exit` to an idle session, then to one mid-turn. Include direct keyboard `/exit` in the same comparison, using a fresh session if the preceding attempt ended it. Record the turn state, exact sender response, visible keyboard feedback, timeline events and timestamps for input, turn completion and session departure. Check whether a queued exit takes effect without another request. No fix is proposed before this test.

### Observations on 2026-12-22 UTC

Before about 11:12 the owner typed `/exit` several times directly into the bashy-wrapped `claude-d485110c` session. It stayed alive and showed no acknowledgement. At about 11:11 and 11:12 the supervisor ran `bashy chat command claude-d485110c exit` from another machine over the outpost SSH route. Both invocations printed `sent command exit (/exit) to claude-d485110c`. The session was still listed and its process alive 25 seconds later. Neither attempt has a corresponding event in `bashy chat timeline`. The same verb ended a Codex session within seconds at 11:12.

The only recorded command event was `#exit claude-d485110c /exit` at 11:17:06. The session left at 11:17:34. The supervisor sent no further exit command. No code or installed binary changed. This session was over a day old, had a long transcript and a backlog of queued steers, and was busy during the attempts. A new idle Claude session joined and left normally within five seconds at 11:19.

Under either explanation, Sprint 956 story 11b466509957 owns the delivery feedback defects. The sender sees `sent` without a queue indication, two attempts have no timeline event, and direct keyboard input gives no sign of pending delivery. Related to story 351235777dd6 and todo 9264e6ceb8f2.
