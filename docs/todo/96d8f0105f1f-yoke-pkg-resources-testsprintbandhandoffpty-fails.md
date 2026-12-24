---
id: 96d8f0105f1f
kind: test
title: yoke pkg/resources TestSprintBandHandoffPTY fails on the dev box at base 0d66e249 and at head alike
seq: 4882
status: done
created: 2026-12-19T09:39:23.662664Z
closed: 2026-12-24T09:36:31.299304Z
---

Observed during todo 02374656 verification: full package run (GOWORK=off go test ./pkg/resources in yoke) fails in TestSprintBandHandoffPTY on the dev box at base 0d66e249ba40940fcd1873121e7e9160fe56f5bc and at head 28cebe031a1912a6758588168d26b6d2cd1937cc alike.
