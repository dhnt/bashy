---
id: 3aa7a0bc26e1
kind: enhancement
title: 'fleet pool: default per-vendor bounds are min 0 / max 1, warm instances only when configured as a service'
seq: 4461
status: done
priority: p1
labels:
    - fleet
reporter: owner
created: 2026-12-15T04:29:01.746179Z
closed: 2026-12-15T05:07:44.997465Z
---

Owner, 2026-12-14: the pool default was min 1 / max 2 warm instances per bound vendor. Used as a regular command by agents, dispatch must keep no warm instance: a lease starts one on demand and release stops it. An outpost that runs the dispatcher as a background service sets min and max per bound vendor (for example 1 and 3) in fleet/pool/settings.json. Change: yoke pkg/agentpool DefaultBounds = {0, 1}; max stays 1 because a max of 0 refuses every lease. Tests: TestPoolDefaultOnDemand; fixtures that exercise warm behaviour now state service bounds. Doc: docs/design-fleet-dispatch.md.
