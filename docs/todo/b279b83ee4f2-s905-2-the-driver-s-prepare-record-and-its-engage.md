---
id: b279b83ee4f2
kind: story
title: S905.2 The driver's prepare record and its engage and review-limit numbers
seq: 4655
status: todo
priority: p1
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T06:57:33.554696Z
sprint: 905
sprint_id: b84ddcc6-c510-56db-99f3-da93162af753
sprint_title: 'The conductor''s loop built in: one driver takes a sprint from backlog to done'
---

Cut out of S905.1 (e584c587478a) on 2026-12-16 because that story grew past one worker's 30 minutes as sections were added to it. This story carries, from that card: the PREPARE record per story (inventory of what exists, triage, priority, cut, brief) and the refusal to dispatch without it; the ENGAGE duty (a question answered with a decision within the set time; the oldest unanswered question in the status); the limit on stories waiting for review that stops new dispatch; review findings returned to the authoring session before a different worker. S905.1 keeps the core loop only: start a worker with the brief it is given, five-minute check and replace, test and review on submit, merge and pin on approval, next, close, resumable, stories closed per hour.
