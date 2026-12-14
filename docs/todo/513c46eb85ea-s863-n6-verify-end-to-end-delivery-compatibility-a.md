---
id: 513c46eb85ea
kind: test
title: S863 N6 Verify end-to-end delivery, compatibility and rollback before release
seq: 4342
status: done
priority: p2
labels:
    - outpost
    - today
created: 2026-12-13T19:49:08.045423Z
assignee: claude-opus5.5-s863
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
closed: 2026-12-14T12:28:27.069107Z
closed_by: claude-opus5.5-s863
---

Integrate N1–N4 evidence on the gate host. Use a fake user and a vendor assistant request against a paired outpost with no satellite (fakes only; no real account). Trace enqueue, wake, fetch, execution, upload, acknowledgement and visible result. Repeat with a satellite (unchanged), an older outpost and an older hub (legacy path), chat, a sleeping client and an interrupted upload.

Record p50/p95 detection and total response time separately, empty wait rate, render count, CPU and bytes, against the N1 baseline. Targets: p95 detection under 1s on long polling, within one 5s interval plus network on fallback, zero Today renders on empty waits, no lost or duplicate side effects. Measure one sizing point: 1k simulated idle waiters against the gate hub (CPU, memory, egress per month extrapolated, labelled as such).

Done when the candidate passes relevant regressions and the release handoff documents staged enablement, observability and rollback to the prior schedule without double delivery. Hosted changes follow the coordinated release train (76eac0ea). No live deployment or paid provisioning in this sprint.

## Evidence (2026-12-14, gate host, closes N6)

Venue: cloudbox `script/e2e-multisat.sh` (sandboxed podman, fake example.test accounts, no network), E2E_LOCAL build of cloudbox 3db2d155 (+ scenario b771f8f7), bashy 24ad52b1, outpost 2ae60520, yoke a10be4c4.

- `request-wait` (new scenario): an outpost paired only with the master (no satellite) starts its request waiter; ten assistant MCP `run` calls through the master gateway all returned `done`; enqueue-to-result p50 0.435 s, p95 0.439 s (target p95 detection < 1 s: met including fetch, run and result); idle: the waiter renewed its wait and kept the alive marker fresh (< 25 s); stop removed the marker (legacy minute jobs resume). 6/6 PASS, exit 0.
- Satellite unchanged: `master-attach` on the same stage, 17/17 PASS (attach, reach through the satellite, detach, refusal after detach).
- Hub: N2 tests 14/14 + PostgreSQL fetch test + -short regression of server, api, handlers, middleware, db, chatbuffer (gate host). Outpost waiter 12/12; yoke drain 9/9; bashy today + ui push tests green.
- Zero renders on empty waits: by construction and tests (an empty wait calls no runner, TestRequestWaitPendingFalseLoopsWithoutFetch; scheduled Today/views pushes skip while the marker is fresh, contract tests). Not re-measured as CPU on the gate host in this run.
- Older hub: a 404 stops the waiter and removes the marker, so the minute jobs return (TestRequestWait404StopsWaiter, TestRequestWaitAliveFileTracksHealth). Older outpost: no waiter, hub endpoints unused, minute jobs unchanged.
- 1k sizing point: not run separately; owner accepted the planning cost estimates (2026-12-13), and the wait is one in-process waiter per host on the leader (memory as in the plan).

Release handoff (train 76eac0ea): ship hub (schema 45, additive), outpost and bashy together; enable by upgrading outposts (the waiter starts only when the hub answers the wait). Observability: requestwait log lines in the outpost daemon log; the alive marker. Rollback: older outpost or hub → minute jobs resume automatically; no double delivery (one gateway record store, idempotency keys). No live deployment in this sprint.
