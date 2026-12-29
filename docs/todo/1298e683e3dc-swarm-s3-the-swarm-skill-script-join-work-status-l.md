---
id: 1298e683e3dc
kind: feature
title: 'Swarm S3: the swarm skill-script: join, work, status, leave, credits'
seq: 5248
status: wontfix
priority: p2
labels:
    - swarm-pool
reporter: owner
created: 2026-12-24T20:33:18.606785Z
sprint: 977
sprint_id: 5d591f67-881f-5c67-a52e-1c28aff67bf0
sprint_title: 'Swarm pool: members of a group take work from shared projects with their own agents'
depends:
    - 40bfe46353f7
closed: 2026-12-28T13:00:13.486718Z
---

Spec: docs/plan-swarm-pool.md. A Bash# skill-script in bashy/examples/swarm/, over existing verbs only; --json on every verb. The member's own agent, own sign-in, sandboxed, a fresh workspace per task. Skips tasks with open depends and picks at random among the best few. Task text and others' results are untrusted data.
Done when: one member serves two projects within their weights, hours and budget; leave and the budget cap both stop cleanly and give the claim back; credits come only from accepted stories, two runs agree, and splitting a task never adds value.

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Sprint 977 closed as won't do at the owner's word, 2026-12-28; never started. The plan stays in docs.
