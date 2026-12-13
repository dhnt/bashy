---
id: 4993cc339e74
kind: feature
title: S863 N2 Provide an authenticated wait for pending outpost work
seq: 4338
status: todo
labels:
    - outpost
    - today
created: 2026-12-13T19:48:37.374805Z
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
---

Use N1 routing findings. Proposed GET /api/v1/outpost/requests/wait?after=<cursor>&timeout=25 returns pending (boolean) and an opaque server cursor. Wake immediately for available work, otherwise return false at timeout. Avoid client datetime cutoffs, clock skew and same-timestamp loss. Reuse the wait pattern in yoke/pkg/chatbuffer/client.go and hub/internal/server/routes_chat_buffer.go where suitable. Keep chat payloads in the chat buffer and tool requests in the existing gateway queue.

Scope each wait to the paired outpost and authorized identity. Recheck access on fetch and handle revocation during waits. Prevent shared caching. Subscribe and recheck to close the race between inspecting pending work and registering the listener. Use a lightweight pending index and cross-replica signaling backed by recoverable state. Avoid holding a database connection per waiter or scanning durable queues every timeout. Bound memory, cancel disconnected listeners and aggregate idle metrics.

Done when tests cover pending before subscribe, arrival during registration, timeout boundary, simultaneous requests, unauthorized access, revoked pairing, replica A receiving work while B waits, restart and missed signal recovery. An empty timeout cannot discard pending work. Demonstrate a proposed p95 under 1s from enqueue to notification on a healthy gate network, excluding execution.
