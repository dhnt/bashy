---
id: 236ac532454e
kind: test
title: 'Use it from a phone after it is deployed: sprint status, steering a steward, approving a request'
seq: 4626
status: todo
priority: p1
labels:
    - uat
reporter: claude-fable5.2
created: 2026-12-16T04:19:41.052783Z
sprint: 901
sprint_id: b9bf4db7-aa34-5dfc-a245-6f7d06e4fee9
sprint_title: 'UAT: checks that need the person, in one place'
---

The one row, kept minimal by owner rule 2026-12-16: UAT is use after deploy, not a gate before it. The owner uses the deployed build from Duet or dots as they would anyway: reads sprint status per outpost, messages and later directs a steward, and approves a request from Needs-you once that ships (the phone is enrolled at an outpost first). Nothing here blocks a deploy or a sprint. Whatever is wrong or awkward is said in plain words and becomes a story on the owning sprint through the feedback loop, and is redone by shaping.

Builds this draws on as they land: the hub release with the wait endpoints and the Sprint 899 candidate; Sprint 898 (the seat from a phone; approval story 6571a4450693). Reference: docs/plan-dogfood-release-assistant-from-phone.md, the owner's checklist.
