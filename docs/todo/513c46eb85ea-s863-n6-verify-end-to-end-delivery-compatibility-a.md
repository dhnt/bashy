---
id: 513c46eb85ea
kind: test
title: S863 N6 Verify end-to-end delivery, compatibility and rollback before release
seq: 4342
status: todo
priority: p2
labels:
    - outpost
    - today
created: 2026-12-13T19:49:08.045423Z
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
---

Integrate N1–N4 evidence on the gate host. Use a fake user and a vendor assistant request against a paired outpost with no satellite (fakes only; no real account). Trace enqueue, wake, fetch, execution, upload, acknowledgement and visible result. Repeat with a satellite (unchanged), an older outpost and an older hub (legacy path), chat, a sleeping client and an interrupted upload.

Record p50/p95 detection and total response time separately, empty wait rate, render count, CPU and bytes, against the N1 baseline. Targets: p95 detection under 1s on long polling, within one 5s interval plus network on fallback, zero Today renders on empty waits, no lost or duplicate side effects. Measure one sizing point: 1k simulated idle waiters against the gate hub (CPU, memory, egress per month extrapolated, labelled as such).

Done when the candidate passes relevant regressions and the release handoff documents staged enablement, observability and rollback to the prior schedule without double delivery. Hosted changes follow the coordinated release train (76eac0ea). No live deployment or paid provisioning in this sprint.
