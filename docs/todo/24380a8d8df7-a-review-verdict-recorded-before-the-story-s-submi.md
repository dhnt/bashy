---
id: 24380a8d8df7
kind: bug
title: A review verdict recorded before the story's submission is not counted at accept, though the rule is review before push
seq: 4933
status: todo
priority: p1
created: 2026-12-20T11:36:41.985999Z
sprint: 945
sprint_id: dab7edc8-4768-532d-ade9-1352dd03e701
sprint_title: 'Measure Bash# communication across bands: person to agent, peer, premier to lower'
---

Seen 2026-12-19 on Sprint 936: the supervisor recorded its approval, the manager then submitted, and sprint accept found no verdict; the supervisor recorded it a second time. The verdict scan in sprint_review_loop.go looks backward only to the last submit. Either count a verdict on the same candidate recorded before submit, or say in the skill that the verdict is recorded after the submission.
