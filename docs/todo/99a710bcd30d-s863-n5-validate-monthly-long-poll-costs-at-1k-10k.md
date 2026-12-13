---
id: 99a710bcd30d
kind: spike
title: S863 N5 Validate monthly long-poll costs at 1k, 10k and 100k online outposts
seq: 4341
status: todo
labels:
    - outpost
    - today
created: 2026-12-13T19:49:07.518986Z
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
---

Planning estimate in USD as of 2026-12-13. Use online non-satellite outposts, not registrations. Assume one always-connected outpost per user, 30 days, 25s idle waits and 512 outbound bytes per timeout. Idle renewals per month = connections × 103,680. Active wake-ups, retries and reconnects can add traffic.

Local Go samples, not production capacity
- Mock HTTPS false response with bearer header. Five 5s checks over a reused connection measured 375 bytes round trip each and 0.67 ms combined client/server CPU per check. A 2,000-check warm loop averaged 0.10 ms CPU. Opening a new connection each time averaged 4,472 bytes and 1.85 ms CPU over 100 checks. No production auth, proxy or database. Round-trip bytes differ from billable outbound.
- 2,000 concurrent plain HTTP waits increased server RSS from 11,216 to 56,928 KiB, about 23 KiB per wait. Reserve 64 KiB each for planning, plus service overhead. No production concurrency limit verified.

Pricing basis
https://docs.digitalocean.com/products/app-platform/details/pricing/
The existing portal and cluster each used one shared 1 vCPU, 1 GiB instance at $12/month, $24 combined compute excluded below. Additional shared instances include 150 GiB each at $12. Dedicated 1 vCPU, 2 GiB instances include 300 GiB each at $39. Inbound free, excess outbound $0.02/GiB. Allowances pool across the team. Model isolated service cost as instances × price + max(0, outbound GiB minus included GiB) × $0.02.

Connected | idle renewals/s | renewals/month | reserved memory | outbound GiB | shared / dedicated monthly | planning budget
1,000 | 40 | 103.68M | 62.5 MiB | 49.44 | 2 × shared $24 / 2 × dedicated $78 | $30
10,000 | 400 | 1.0368B | 625 MiB | 494.38 | 2 × shared $27.89 / 2 × dedicated $78 | $80
100,000 | 4,000 | 10.368B | 6.10 GiB | 4,943.85 | 12 × shared $206.88 / 12 × dedicated $494.88 | $500

Single shared instance at 1k could cost $12 without redundancy. The $30 target assumes shared capacity. These budgets cover idle notifications only and do not authorize spending. Exclude database upgrades (inventory access unavailable), broker, logs, tool work, actual Today payloads and AI. At 100k, 5s fallback gives 20k checks/s, 51.84B/month and 24,719 GiB, about $494 before allowances versus $99 for 25s waits. At 10% online, 100k registrations use the 10k row.

Done when authorized test capacity establishes measured or explicitly extrapolated sizing at each tier. Compare 5s, 25s and optionally 50s if ingress permits. Check proxy timeouts, connection limits, CPU, RSS, billed egress, auth and database operations, replica signals, log volume, busy traffic and reconnect storms. Include 10%, 30% and 100% online scenarios, failure headroom, pricing date and revised all-in estimates. Label untested tiers clearly. No production load test or resource purchase implied.
