---
id: 5b229c657361
kind: task
title: S863 N3a Host-scoped gateway drain in yoke (fetch endpoint, existing executor and outbox)
seq: 4375
status: done
priority: p0
created: 2026-12-14T11:27:34.896002Z
assignee: claude-opus5.5-s863
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
closed: 2026-12-14T11:36:10.476182Z
closed_by: claude-opus5.5-s863
---

Split from N3 (conductor 2026-12-14): the gateway executor (pkg/weave gatewayConductor) is unexported and only reached through weave conduct, which lists every task. N3a exports one in-process drain pass that the outpost waiter (N3) calls on pending gateway work. Contract: docs/outpost-request-wait-wire.md.
