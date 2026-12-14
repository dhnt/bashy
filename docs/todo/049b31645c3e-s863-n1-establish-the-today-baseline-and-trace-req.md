---
id: 049b31645c3e
kind: spike
title: S863 N1 Establish the Today baseline and trace request delivery
seq: 4337
status: done
priority: p1
labels:
    - outpost
    - today
created: 2026-12-13T19:48:36.821156Z
assignee: claude-opus5.5-s863
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
closed: 2026-12-14T11:30:57.832985Z
closed_by: claude-opus5.5-s863
---

Goal agreed for planning on 2026-12-13. An online outpost without a satellite should learn of a user or vendor assistant request promptly, fetch it, do the work locally and return the result. Leave satellite delivery instant. No implementation or rollout was requested during filing.

Findings
- bashy/examples/today/runner/engine.bsh installs today-push every 1m and a forced heartbeat every 15m. The default schedule daemon checks due jobs every minute. A 5s job alone will not suffice. The inspected local jobs referenced a missing temporary executable and work directory. Last-run timestamps do not prove delivery. Verify stable executable registration and successful hub receipt on a clean install and an upgrade.
- pushToday renders first, then hashes compact JSON including generated_at. The timestamp changes each render and defeats unchanged-content suppression. Three local JSON runs took 3.54, 5.83 and 11.31s, about 1.8 CPU-seconds each, 3,097–3,217 compact bytes. A 5s render loop could consume about 36% of a core and overlap. These samples are indicative, not percentiles.
- Trace gateway tool requests through the satellite or weave conduct path separately from buffered chat intake associated with Today. Check existing work 34ae0d75402a, 889d8e8d26c0, eae7633dc603 and a2f0b4db6825. Confirm current behavior before removing any schedule.

Done when a gate-host trace records idle and active CPU, bytes, render count, receipt, and elapsed time for detection, fetch, execution, render, upload and display separately. Identify the existing source of truth and acknowledgement for each request type. Record failures independently.

## Evidence so far (2026-12-14, conductor; partial)

Gate host (the Linux test VM on the Windows test host), sandbox HOME, fake hub, fakes only. bashy built at 4e90bc58 (baseline) and 2bc02153 (N4a).

- `today` is not a command in a fresh HOME until the defaults installer registers it (`bashy-defaults apply`); the first run measured nothing for push for that reason. The second run (with the installer) finished, but its log could not be read: the host's WSL service stopped answering (Wsl/Service/0x8007274c) right after. Restarting WSL there bounces other live machines, so it waits for a decision. Log: /root/s863/n1b.log in that VM.
- `bashy ui push --default --scheduled` (the 1 m today-views job): first run 110 s wall, about 470 CPU-s user + 104 s sys (one-time compile); later runs 0.86-0.97 s wall, 1.2-1.5 CPU-s, and no upload when unchanged (only 3 profile GETs). Idle cost about 1,900 CPU-s/day, the same order as the Today render. Retiring it (N4) matters as much as today-push.
- First run after an upgrade costs minutes of CPU for the views job: note for N6 rollout and rollback.

Trace from the code (where each request type lives, how it is acknowledged):
- Gateway tool request from an assistant: durable gateway task on the hub plus task events; the outpost acknowledges with state/result events (idempotency key) and keeps an outbox. With no satellite only `bashy weave conduct` picks it up (3 s poll over every task); it is not started by default, so by default the request stays queued and the assistant gets `queued` after 25 s.
- Today read by an assistant: the stored pushed copy first, then the live satellite route, then a pull directive (25 s) that again needs a puller.
- Chat and meet posts: the hub chat delivery buffer (cursor, acknowledgement endpoint). The intake pass that files them runs inside the Today render (`inbox --json`, `chat read --json`), so the 1 m today-push job is the only chat pickup for an outpost with no satellite.
- Approvals: gateway `needs-approval` state events, shown on Today.

Left for N1: Today render and push counts with Today installed (baseline vs N4a), and the hub-side receipt timings (move to N6, which runs a hub).

## Evidence (2026-12-14, gate host = the Windows fleet host's Linux distro; closes N1)

Sandbox HOME, Today installed by `bashy-defaults apply` (installs today-push 1m, today-views 1m, today-heartbeat 15m), fake hub on loopback, fakes only. Builds 4e90bc58 (baseline), 2bc02153 (N4a), fa916942 (N4a + sprint:status time fix).

| Step | wall | CPU (user+sys) | hub traffic |
|---|---|---|---|
| `today --json` render | 2.3-35 s (cold reads), 2.3-4.3 s typical | 1.5-4.3 s | none |
| `today push` (render + chat intake + upload) | 3.5-23 s | 4.5-8.2 s | ~4 profile GETs + 1 PUT (1.8-2.2 KB) per run |
| `ui push --default --scheduled` (today-views) | 1.3-2.6 s (first run 67-110 s compile) | 1.2-2.2 s | profile GETs; PUTs only when changed |
| `bashy-defaults apply` first run | 67 s | ~324 s | |

Idle cost per outpost from the two 1 m jobs: about 6.5 CPU-s per minute, ~9,400 CPU-s/day (~11% of a core), plus ~5 hub requests per minute. Higher than the plan's dev-box estimate, so the N4 gain is larger.

Unchanged-suppression: baseline uploaded 5/5; N4a 5/5; N4a + fa916942 6/6. Two-render diffs found the causes: `generated_at` (fixed, N4a), `sprint:status.time` (fixed, bashy fa916942), the `updating` list of slow reads still in flight (random order; partial renders: N4 must not upload a partial page or must order it), and new feedback todos filed by every render (Sprint 851 intake regression, p1 todo e33fb643, owner notified). N4 acceptance (idle push unchanged) depends on e33fb643.

Hub-side receipt and per-step request timings (enqueue, wake, fetch, result) need a hub with the N2 endpoint and move to N6.
