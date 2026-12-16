---
id: fc3a9d1e954f
kind: task
title: 'S898.2b gateway steward ping: normal flag syntax takes the attributed path'
seq: 4629
status: done
priority: p1
created: 2026-12-16T04:24:17.1235Z
assignee: claude-opus5.5-s562
sprint: 898
sprint_id: 252bba6b-f15e-5bf1-87b2-265f53eb69d7
sprint_title: 'The assistant seat from a phone: steer stewards through the gateway'
closed: 2026-12-16T06:35:33.683424Z
closed_by: claude-fable5.2
---

Codex P1 on 6762b0e2 #2: gatewayCommandWords keeps flag values, so 'steward ping --body "x"' misses the in-process path. Fix on top: parse flags with their values; test production argv without a bashy prefix.
