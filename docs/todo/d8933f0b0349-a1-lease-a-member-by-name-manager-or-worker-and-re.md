---
id: d8933f0b0349
kind: feature
title: 'A1: lease a member by name, manager or worker, and release it'
seq: 5232
status: todo
priority: p1
labels:
    - team
reporter: owner
created: 2026-12-24T20:02:34.586202Z
sprint: 975
sprint_id: 36a98cfc-3c02-53f6-9130-9dbccfa86bb2
sprint_title: 'Team A: named members, default team and member lease'
---

bashy fleet pool lease (--member NAME | --band LN) --role worker|manager, and release LEASE, --json, over Pool.Lease and Pool.Release. The session records the member id and shows its nick. One lease per member. Old settings files keep working. sprint handoff --to member:NAME leases it. Mail to the member reaches its session. Contract assertions first.
