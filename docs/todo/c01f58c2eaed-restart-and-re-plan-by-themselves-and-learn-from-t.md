---
id: c01f58c2eaed
kind: feature
title: Restart and re-plan by themselves, and learn from the results
seq: 1798146187
status: todo
priority: p3
labels:
    - agents
created: 2026-12-27T18:59:05.373016Z
depends:
    - 12d223997bae
    - 3d0ab0a21857
---

Owner 2026-12-27: not critical for v1.0.0; taken out of Sprint 993 and kept in the backlog.


Steps 5 and 7 of 83b91f83240d. Waits for the measurement.
The supervisor's existing watch triggers: at a finished story when the session is about 60% full or has been shortened once; at 85% ask for a checkpoint; after 24 hours at the next boundary; other signals later (repeated work, a broken rule, the same test failing again, many outside changes). One attempt per boundary. A spent budget never triggers a restart.
Each restart and re-plan leaves a record: trigger, cost, what it saved or broke. Auto-evolve reads the records and proposes new limits. It changes only those limits, never a sprint's goal, budget or rules.
Accept, with a fake clock: 60% in mid-task does nothing; 60% at a boundary restarts once; a spent budget never; no quota parks the sprint with the reason.
