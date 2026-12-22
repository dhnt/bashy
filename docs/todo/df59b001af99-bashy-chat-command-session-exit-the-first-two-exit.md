---
id: df59b001af99
kind: bug
title: 'bashy chat command SESSION exit: the first two /exit commands did not end a Claude session; a third one did.'
seq: 5053
status: todo
priority: p1
created: 2026-12-22T11:20:48.16566Z
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
---

Supervisor observation, 2026-12-22 UTC. From another machine over the outpost SSH route, the supervisor ran `bashy chat command claude-d485110c exit` at about 11:11 and 11:12. Both invocations printed `sent command exit (/exit) to claude-d485110c`. After 25 seconds the session was still listed and its process was alive. Neither invocation appears in `bashy chat timeline`. The same verb ended a Codex session within seconds at 11:12.

At 11:17:06 the timeline records one command event, `#exit claude-d485110c /exit`. The session left at 11:17:34. The supervisor did not send the third command. Its sender is unknown. A repository push claim was live during the first two attempts, so the session may have been mid-turn. No code or installed binary changed between attempts.

The owner suspects a regression in the change for an agent without /exit support. This is unverified. Investigate the two missing timeline events, compare busy and idle delivery, and trace the exit mapping history in the session adapter.

Related to Sprint 956 story 351235777dd6 and todo 9264e6ceb8f2.
