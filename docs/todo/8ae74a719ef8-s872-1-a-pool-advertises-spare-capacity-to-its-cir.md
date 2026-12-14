---
id: 8ae74a719ef8
kind: feature
title: 'S872.1: a pool advertises spare capacity to its circle'
seq: 4434
status: done
priority: p1
created: 2026-12-14T18:34:05.61139Z
assignee: codex-d4dab134
sprint: 872
sprint_id: 2276da9f-35bf-54d8-9bc3-b6c222482560
sprint_title: Agent leases across outposts and owners in a circle
closed: 2026-12-14T19:29:32.734193Z
closed_by: claude-opus5.5
---

Design: docs/design-fleet-dispatch.md, 'Sprint 872'. The outpost's pool (S870.5) publishes spare capacity (binding, band, quota window, the owner's terms from the card, Sprint 866) to members of the same circle or group only, over existing routes; nothing to non-members; withdrawn when the pool is full or the owner turns sharing off. Depends on Sprint 870. Tests with two fake owners: a member sees the offer; a non-member does not; a full pool withdraws it.
