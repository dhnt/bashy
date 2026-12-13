---
id: 513c46eb85ea
kind: test
title: S863 N6 Verify end-to-end delivery, compatibility and rollback before release
seq: 4342
status: todo
labels:
    - outpost
    - today
created: 2026-12-13T19:49:08.045423Z
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
---

Integrate N1–N5 evidence on the approved gate host. Use an actual user and a vendor assistant request against a paired outpost with no satellite. Trace enqueue, wake, fetch, execution, upload, acknowledgement and visible result. Repeat with a satellite, older clients and hubs, chat, local-only edits, sleeping clients, multiple replicas, interrupted uploads and reconnect bursts.

Record p50/p95/p99 detection and total response times separately, including empty wait rate, retry rate, render count, CPU, memory, bandwidth and delivery errors. Target p95 detection under 1s on healthy long polling and within one 5s interval plus network overhead on fallback. Empty waits should produce zero Today renders. Verify no missing or duplicate side effects, stable resource use, and agreement with or explicit revision of N5 budgets.

Done when the candidate passes relevant regressions and the release handoff documents staged enablement, observability, rollback to the prior working schedule without double delivery, and remaining uncertainties. Hosted changes follow the coordinated release train (76eac0ea). No live deployment or paid provisioning in this sprint.
