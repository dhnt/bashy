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

Use N1 routing findings. Proposed GET /api/v1/outpost/requests/wait?after=<cursor>&timeout=25 returns pending (boolean) and an opaque server cursor. Wake immediately for available work, otherwise return false at timeout. No client datetime cutoffs. Model it on the chat buffer wait in the public wire contract (docs/chat-delivery-buffer-wire.md; client side yoke/pkg/chatbuffer/client.go). Keep chat payloads in the chat buffer and tool requests in the existing gateway task queue; the wait only signals.

One wait per paired outpost covers both its gateway requests and its seated chat buffers, so a host never needs one long poll per seat. Scope the wait to the paired outpost and authorized identity; recheck access on fetch and end the wait on revocation. No shared caching. Subscribe, then recheck, to close the race between inspecting pending work and registering. Follow the hub's existing single-owner waiter model; cross-replica signalling is in scope only if N1 finds more than one waiter owner in the gate deployment. Bound memory and cancel disconnected listeners.

Hub-side implementation notes are kept with the hosted plane, not in this public store.

Done when tests cover pending before subscribe, arrival during registration, timeout boundary, simultaneous requests, unauthorized access, revoked pairing, and restart recovery. An empty timeout cannot discard pending work. p95 under 1s from enqueue to notification on a healthy gate network, excluding execution.
