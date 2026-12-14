---
id: 9592a2c84b51
kind: feature
title: 'S870.6: leases from the pool, and sprint handoff to a band'
seq: 4433
status: done
priority: p1
created: 2026-12-14T18:33:37.948446Z
assignee: codex-3f22cd15
sprint: 870
sprint_id: 8ab00198-884b-5ed7-8349-3148868fbf18
sprint_title: 'Fleet dispatch: score assignments from quota, host and repo readings'
closed: 2026-12-14T18:58:24.269396Z
closed_by: claude-opus5.5
---

Design: docs/design-fleet-dispatch.md, 'Agent pool and leases'. A request (band floor, vendor preference, repo, role manager or worker) gets an exclusive lease on a warm instance chosen by the S870.2 decision, or one started within the caps; none available fails with the cause and when capacity frees. bashy sprint handoff N --to band:L4 --reviewer SEAT -m BRIEF leases an instance and hands off to it; the lease ends with sprint end or the handback, which recycles the instance (S870.5). A supervisor or manager never starts or stops an agent itself. Builds on todo ebb4a18f (claims released at handback, sprint wait) and todo 0230db63 (handoff --to/--reviewer). Tests with fake agents: lease exclusive; band floor and vendor preference honoured; handoff to band:L4 leases and steers; end releases and recycles; no capacity fails with the fix.
