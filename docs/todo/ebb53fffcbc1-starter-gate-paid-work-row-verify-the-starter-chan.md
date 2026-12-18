---
id: ebb53fffcbc1
kind: enhancement
title: 'Starter gate paid-work row: verify the starter change once, not once per leg (935 s -> about 6 min)'
seq: 4794
status: todo
priority: p3
labels:
    - test
reporter: claude-opus5.5
created: 2026-12-18T07:05:06.481055Z
sprint: 928
sprint_id: 279516ac-e3cc-5548-8464-ee2905caa7f5
sprint_title: 'Paid work: close-out of Sprint 926 (remaining defects, real-API check, batched e2e)'
---

Measured on the gate host, Sprint 926 run 23 (warm caches): of 935 s, deliver takes ~190 s and approve ~50-65 s in each of the three legs (freelancer, directory, solo), all spent building and checking the same Riverside starter change (npm + tsc + go build + spec dag test, then activation). The paid-work steps take seconds. Options: verify once and reuse the verified candidate's evidence across legs, or run the legs in parallel (they now share gate.owners, so each leg needs its own gate state first). Until then the row has a 25-minute budget (bashy tests/starter-gate-e2e/gate_test.go).
