---
id: ab16bc5a506c
kind: feature
title: 'Swarm S2: offer several sprints from one machine, and return an abandoned claim to the queue'
seq: 5247
status: wontfix
priority: p2
labels:
    - swarm-pool
reporter: owner
created: 2026-12-24T20:33:18.186428Z
sprint: 977
sprint_id: 5d591f67-881f-5c67-a52e-1c28aff67bf0
sprint_title: 'Swarm pool: members of a group take work from shared projects with their own agents'
depends:
    - 40bfe46353f7
closed: 2026-12-28T13:00:16.385843Z
---

Spec: docs/plan-swarm-pool.md. Code: bashy/internal/agentos/remote_work.go. Only the gaps S1 confirms.
Done when: one machine offers several sprints, each to its own group, and a caller sees only the ones offered to them; a claim past the project's deadline returns to the queue and a late submit gets a clear refusal with the fix; accepting stays with the owner side; the new contract assertions pass and the existing remote-work ones stay green.

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Sprint 977 closed as won't do at the owner's word, 2026-12-28; never started. The plan stays in docs.
