---
id: 432bda8de029
kind: task
title: 'S898.2a gateway steward ping in process: validate the exact argv and write the gateway audit before posting'
seq: 4628
status: done
priority: p1
created: 2026-12-16T04:24:16.518367Z
assignee: claude-opus5.5-s562
sprint: 898
sprint_id: 252bba6b-f15e-5bf1-87b2-265f53eb69d7
sprint_title: 'The assistant seat from a phone: steer stewards through the gateway'
closed: 2026-12-16T06:35:26.146884Z
closed_by: claude-fable5.2
---

Codex P1 on 6762b0e2 (/private/tmp/s898-review/codex-review-6762b0e2.md #1): unknown flags reach steward.Ping and the gateway run audit is skipped. Fix on top of 6762b0e2: strict argv (steward ping, --body/--priority with values only, else refused) and an audit event (fail closed) before posting.
