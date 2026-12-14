---
id: 907d49c6d36a
kind: feature
title: 'S870.5: an agent pool per outpost with a managed life cycle'
seq: 4432
status: done
priority: p1
created: 2026-12-14T18:33:37.538482Z
assignee: codex-3f22cd15
sprint: 870
sprint_id: 8ab00198-884b-5ed7-8349-3148868fbf18
sprint_title: 'Fleet dispatch: score assignments from quota, host and repo readings'
closed: 2026-12-14T18:58:19.421448Z
closed_by: claude-opus5.5
---

Design: docs/design-fleet-dispatch.md, 'Agent pool and leases' (owner 2026-12-14). The dispatcher keeps warm instances of agent bindings (tool:model) at a band as steerable background sessions (bashy chat -i --agent on a pty; a person can attach). Per vendor min and max (default 1 and 2), clamped by host pressure (memory, CPU, disk per instance), the account's quota window (S870.1) and a total cap; under pressure it shrinks toward 0. Idle instances are probed (chat.ProbeAgent); a signed-out or hung one is replaced and reported as a venue state. A released instance is stopped and a fresh one started to keep the minimum (fresh context per sprint). bashy fleet pool status [--json] shows instances, state, band, lease and caps; settings are data the owner shapes. Tests with fake agent binaries: min reached at start; max and pressure caps hold; quota-exhausted vendor not prewarmed; recycle on release; unhealthy replaced.
