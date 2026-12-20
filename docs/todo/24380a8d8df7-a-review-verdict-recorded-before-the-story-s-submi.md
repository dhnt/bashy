---
id: 24380a8d8df7
kind: bug
title: A review verdict recorded before the story's submission is not counted at accept, though the rule is review before push
seq: 4933
status: todo
priority: p1
created: 2026-12-20T11:36:41.985999Z
sprint: 947
sprint_id: e6a39621-5526-532e-9003-7bb2092f9921
sprint_title: 'First work on the new dev machine: secrets, four open defects and decisions, and the saved kb'
---

Seen 2026-12-19 on Sprint 936: the supervisor recorded its approval, the manager then submitted, and sprint accept found no verdict; the supervisor recorded it a second time. The verdict scan in sprint_review_loop.go looks backward only to the last submit. Either count a verdict on the same candidate recorded before submit, or say in the skill that the verdict is recorded after the submission.
