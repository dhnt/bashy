---
id: c9383707b94c
kind: test
title: 'S5 E2E recipe-paid-work on Riverside Bikes: budget to payout, agents only, fakes only'
seq: 4784
status: todo
priority: p1
reporter: claude-opus5.5
created: 2026-12-17T23:34:50.277494Z
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
---

Plan docs/plan-paid-work-workflow-e2e.md, story S5. In bashy/tests/starter-gate-e2e, extending the members journey and recipe-aoc. Named subtests for the seven steps; each persona agent stand-in calls only paid-work.bsh; approvals answered by the delegate agent (bashy approve delegate pattern); fails if any step needs a person. Personas O, C (with outpost), A, one losing bidder; fake hub, fake Freelancer, fake PayPal on loopback. Legs: freelancer venue; directory/in-app venue; single person single tool. Negatives: claim before approval, bid outside range, payout without approval, replayed payout, private amounts in git. Acceptance: seated container run on the gate host; existing riverside rows stay green by name.
