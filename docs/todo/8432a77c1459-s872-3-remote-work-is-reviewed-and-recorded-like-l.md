---
id: 8432a77c1459
kind: feature
title: 'S872.3: remote work is reviewed and recorded like local work'
seq: 4436
status: done
priority: p1
created: 2026-12-14T18:34:06.459237Z
assignee: codex-d4dab134
sprint: 872
sprint_id: 2276da9f-35bf-54d8-9bc3-b6c222482560
sprint_title: Agent leases across outposts and owners in a circle
closed: 2026-12-14T19:29:40.769602Z
closed_by: claude-opus5.5
---

Design: docs/design-fleet-dispatch.md, 'Sprint 872'. The remote worker works in its own clone and pushes a branch; the reviewer seat reviews and accepts it as any story; sprint end releases the remote lease (recycle on the hosting pool) and leaves a signed standing record (Sprint 866 S866-3) for both seats. Sandbox e2e end to end with two owners and fake agents.
