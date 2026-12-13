---
id: 049b31645c3e
kind: spike
title: S863 N1 Establish the Today baseline and trace request delivery
seq: 4337
status: todo
labels:
    - outpost
    - today
created: 2026-12-13T19:48:36.821156Z
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
---

Goal agreed for planning on 2026-12-13. An online outpost without a satellite should learn of a user or vendor assistant request promptly, fetch it, do the work locally and return the result. Leave satellite delivery instant. No implementation or rollout was requested during filing.

Findings
- bashy/examples/today/runner/engine.bsh installs today-push every 1m and a forced heartbeat every 15m. The default schedule daemon checks due jobs every minute. A 5s job alone will not suffice. The inspected local jobs referenced a missing temporary executable and work directory. Last-run timestamps do not prove delivery. Verify stable executable registration and successful hub receipt on a clean install and an upgrade.
- pushToday renders first, then hashes compact JSON including generated_at. The timestamp changes each render and defeats unchanged-content suppression. Three local JSON runs took 3.54, 5.83 and 11.31s, about 1.8 CPU-seconds each, 3,097–3,217 compact bytes. A 5s render loop could consume about 36% of a core and overlap. These samples are indicative, not percentiles.
- Trace gateway tool requests through the satellite or weave conduct path separately from buffered chat intake associated with Today. Check existing work 34ae0d75402a, 889d8e8d26c0, eae7633dc603 and a2f0b4db6825. Confirm current behavior before removing any schedule.

Done when a gate-host trace records idle and active CPU, bytes, render count, receipt, and elapsed time for detection, fetch, execution, render, upload and display separately. Identify the existing source of truth and acknowledgement for each request type. Record failures independently.
