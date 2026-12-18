---
id: f923072b9a55
kind: bug
title: sprint instruct cannot reach a manager leased from the pool
seq: 4853
status: todo
priority: p2
labels:
    - workflow
created: 2026-12-18T23:29:59.007632Z
---

Seen in Sprint 929, 2026-12-18. After 'sprint handoff --to band:L4' leased a pool seat as manager, 'bashy sprint instruct 929 --instruction TEXT' failed: 'managed session sprint-929-manager cannot claim POOL-SEAT: live session is interactive'. 'bashy mb send --to POOL-SEAT TEXT' delivered at once. Expected: instruct delivers to whoever holds the sprint, or its error names the mb send command.
