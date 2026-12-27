---
id: c01f58c2eaed
kind: feature
title: Restart and re-plan by themselves, and learn from the results
seq: 1798146187
status: todo
priority: p2
labels:
    - agents
created: 2026-12-27T18:59:05.373016Z
sprint: 993
sprint_id: 5fca3775-c6dd-5fc2-a19b-94f869f1d394
sprint_title: Today and long-running agents
depends:
    - a4a0af3f3c81
    - 12d223997bae
    - 3d0ab0a21857
---

Steps 5 and 7 of 83b91f83240d. Waits for the measurement.
The supervisor's existing watch triggers: at a finished story when the session is about 60% full or has been shortened once; at 85% ask for a checkpoint; after 24 hours at the next boundary; other signals later (repeated work, a broken rule, the same test failing again, many outside changes). One attempt per boundary. A spent budget never triggers a restart.
Each restart and re-plan leaves a record: trigger, cost, what it saved or broke. Auto-evolve reads the records and proposes new limits. It changes only those limits, never a sprint's goal, budget or rules.
Accept, with a fake clock: 60% in mid-task does nothing; 60% at a boundary restarts once; a spent budget never; no quota parks the sprint with the reason.
