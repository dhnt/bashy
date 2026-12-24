---
id: b12b007c78d7
kind: question
title: 'A needs request''s default is not applied at its deadline: nothing decides it by itself'
seq: 5166
status: todo
priority: p3
labels:
    - ask
reporter: zcode-glm-5.4
created: 2026-12-24T06:04:20.297961Z
---

Today nothing applies a needs request's default when the request passes its deadline. pkg/ask/need.go documents Need.Default as the offered option proposed if the person gives no preference, and says it does not decide the request on timeout; past its deadline a request is overdue and keeps waiting (NeedTTL is 30 days). The owner's card todo 0f9bac257239 assumed otherwise and asked for the label 'default, applies at DEADLINE'. On the reviewer's decision (Sprint 968, 2026-12-24) the card says only what is true: the mark reads 'Default', and when the request has a deadline a small note reads 'not applied by itself'. Open question for the owner: should the default be applied when the deadline passes? That would record a decision without the person, so it is a behaviour change of its own, with the non-delegable risk tags left out of it. Not built under 0f9bac257239.
