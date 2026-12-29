---
id: 7764744298b8
kind: feature
title: 'Swarm S4: the check interface and project template, with Lean as the first check'
seq: 5249
status: wontfix
priority: p2
labels:
    - swarm-pool
reporter: owner
created: 2026-12-24T20:33:19.026962Z
sprint: 977
sprint_id: 5d591f67-881f-5c67-a52e-1c28aff67bf0
sprint_title: 'Swarm pool: members of a group take work from shared projects with their own agents'
depends:
    - 40bfe46353f7
closed: 2026-12-28T13:00:15.356778Z
---

Spec: docs/plan-swarm-pool.md (Rules, Checks by kind of work). A check takes a candidate and returns accept, reject or inconclusive with evidence, and runs on the owner's side. Lean uses lake comparator --paranoid on Linux, offline and unprivileged.
Done when: good proofs pass; a changed statement, sorry, an extra axiom, an edited check and a sandbox escape attempt are all refused; a second, non-Lean check (tests pass) works through the same interface unchanged.

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Sprint 977 closed as won't do at the owner's word, 2026-12-28; never started. The plan stays in docs.
