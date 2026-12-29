---
id: cba7419be3cb
kind: test
title: 'Swarm S5: two-project sandbox end-to-end, then the live Lean pilot'
seq: 5250
status: wontfix
priority: p2
labels:
    - swarm-pool
reporter: owner
created: 2026-12-24T20:33:19.452889Z
sprint: 977
sprint_id: 5d591f67-881f-5c67-a52e-1c28aff67bf0
sprint_title: 'Swarm pool: members of a group take work from shared projects with their own agents'
depends:
    - ab16bc5a506c
    - 1298e683e3dc
    - 7764744298b8
closed: 2026-12-28T13:00:17.57304Z
---

Spec: docs/plan-swarm-pool.md (Pilot). First the sandbox: two projects with different checks in one group, several fake owners, a dropout, a duplicate, a cheater and the hub offline, with no person involved, twice from a clean state.
Then the pilot, only after the owner decides the theorem, maintainers, private repo name and invitation list (through bashy approve). 5 to 20 invited people; contributors agree up front to the licence and to later publication.
Done when: the report gives the gate figures with raw logs and the single-agent comparison, whether or not the gate is met.

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Sprint 977 closed as won't do at the owner's word, 2026-12-28; never started. The plan stays in docs.
