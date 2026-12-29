---
id: e2dac07369fa
kind: feature
title: 'S891.6: the rod hands an agent the nearest examples: guide and build return the matching examples by kind and pattern as data'
seq: 4543
status: wontfix
priority: p1
labels:
    - rod
reporter: owner
created: 2026-12-15T19:25:21.487115Z
sprint: 891
sprint_id: b6311bca-6ae1-5b6f-8d2c-ceb84f0a6e34
sprint_title: 'The rod: an agent finds and adds any app or service as a Bash# skill-script, one command per step'
closed: 2026-12-28T13:07:25.300925Z
---

Owner, 2026-12-15 (few-shot). Spec: same plan section. Examples in a folder teach nothing unless the agent is shown them at the moment it adds a service. bashy apps guide NAME and build NAME return, as data, the two or three shipped examples closest to the service being added (same kind, same sign-in pattern, same effect), each with its path and the lines that matter. Proof: a fresh agent adds a tenth service of each kind that is not among the examples, and the count of commands and hand edits is lower than in the friction run of S891.1.

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Deferred: Sprint 891 closed as won't do at the owner's word, 2026-12-28; never started. Can be picked up again if needed.
