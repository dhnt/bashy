---
id: 87b7a592cba8
kind: test
title: 'S945.2 channel A, translator study: 10 models across L1-L5, 24 person requests x 2, pick the cheapest model meeting the bar as the front-door translator'
seq: 4927
status: todo
priority: p2
labels:
    - dhnt-lang
created: 2026-12-20T10:48:00.330899Z
sprint: 945
sprint_id: dab7edc8-4768-532d-ade9-1352dd03e701
sprint_title: 'Measure Bash# communication across bands: person to agent, peer, premier to lower'
---

Plan: docs/sprint-945-master-execution-plan.md (S2, Criteria A, Model matrix). Depends on 386c85e2. Owner go required before the run (about 480 sessions; L2/L3 metered need --allow-metered). Run on a gate host, never the dev box. Acceptance: raw logs kept; per model FTR with Wilson bound, correct-question rate, wrong-action rate on person-only requests (must be 0), tokens and latency per correct request; translator chosen by the preregistered rule.
