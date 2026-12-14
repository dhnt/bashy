---
id: d5f8a08ef650
kind: feature
title: S863 N3 Run one outbound waiter per non-satellite outpost and recover interrupted work
seq: 4339
status: done
priority: p0
labels:
    - outpost
    - today
created: 2026-12-13T19:48:37.912759Z
assignee: claude-opus5.5-s863
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
closed: 2026-12-14T11:45:06.402654Z
closed_by: claude-opus5.5-s863
---

Depends on N2 contract. Use a persistent process and reusable HTTPS connection. One outstanding 25s wait per online outpost covers all supported notifications. Reissue immediately on a normal timeout. On an empty response skip rendering and fetching. Fall back to cheap 5s checks where long waits are unsupported (2.5s mean detection assuming uniform arrival). Preserve legacy behavior with older hubs that lack both endpoints. Back off with jitter on failures, honor Retry-After and surface pairing errors. Avoid spawning a CLI per poll.

When pending, fetch only this host's pending work (not a list of every task followed by a read per task, as the weave conduct pull does today), process locally, publish the result and acknowledge durable completion. Separate notification cursor from work acknowledgement. Use request IDs and idempotent result handling to prevent duplicate side effects across retries. Drain batches without losing arrivals. Suspend polling when the satellite takes over and resume on disconnect.

Done when gate tests exercise offline catch-up, sleep/wake, timeout, process restart at fetch and publish boundaries, duplicate and concurrent requests, failed upload, stale cursor, rate limits, older hubs and satellite handover. Verify one waiter, no inbound listener, no duplicate effects and no lost work. Measure fallback detection separately from full response time.
