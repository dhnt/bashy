---
id: fa6cae3c99ec
kind: feature
title: S889.1 step 4 — deliver a request addressed to a member agent after sign-up
seq: 4509
status: assigned
priority: p1
reporter: instance/5102688b-d03c-44f0-bf69-e3b19e9c07ec
created: 2026-12-15T18:41:44.170808Z
assignee: pool-onn2mydma6oscfz6
sprint: 887
sprint_id: eb2c78d2-dbf4-5a32-b82b-010358fda863
sprint_title: 'A request reaches a member''s agent: addressed task, claim and answer through a vendor assistant'
parent: d3f75e1d2e72
depth: 1
---

The paired searcher can read the profile but chat send to the member.client address returns recipient-unknown. Return an addressed task receipt usable on the pull route. See 5c40de2d. Reproduce from bashy with bashy dag -f tests/starter-gate-e2e/dag.md native-members.
