---
id: 840f8f3eab1c
kind: bug
title: Sprint actions by the person through a vendor assistant are recorded as bypass and as the host, not as the person
seq: 4758
status: todo
priority: p1
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-17T16:48:59.617605Z
sprint: 1010
sprint_id: 58ccd4b6-b2a6-5b84-b74c-de564c814745
sprint_title: The everyday path works from the person's own AI assistant
---

Found by Sprint 916 R1, 2026-12-17, from dots in the browser. After 'sprint take 916 --owner NAME' through the gateway, the later 'sprint assign --dry-run' and 'sprint move 916 doing' from the same assistant appear on the sprint thread as 'conductor (bypass): assign' and 'conductor (bypass): move'; 'todo prepare' records 'prepared by' the host name; the comment is attributed to 'conductor'. The chain-of-command page says a session started by the person is the person, with the tool as a channel note. Wanted: gateway calls from the owner's assistant carry the owner's identity and the assistant as the channel, and are not counted as a bypass of the seat. Related: story f5a8581a72fe (Sprint 913 identity contract). Record: docs/sprint-916-remote-steering-record.md.

Also seen: the prepare done from the assistant wrote the machine name as prepared_by into the story file of a public repository, which the scrub gate then refused at commit. The stories were prepared again under the manager name.
