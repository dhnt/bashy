---
id: 1d71232cafd1
kind: feature
title: S863 N4 Render Today on demand while preserving local updates and chat intake
seq: 4340
status: done
priority: p1
labels:
    - outpost
    - today
created: 2026-12-13T19:49:06.999108Z
assignee: claude-opus5.5-s863
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
closed: 2026-12-14T12:28:31.147075Z
closed_by: claude-opus5.5-s863
---

Depends on N1 and N3. Replace the unconditional minute jobs, today-push and today-views (bashy ui push --default --scheduled), only after confirming equivalent intake. The intake pass that today-push runs today moves onto the waiter's wake; its cost is in the response path (see todo 889d8e8d26c0 for the intake pass's own speed-up, tracked separately). Wake for explicit user or vendor assistant refresh, buffered chat, approvals and meaningful local changes. Coalesce bursts of local changes over a proposed 2s window, serialize renders and rerun if dirtied during work. Preserve 15m liveness and old-client compatibility. A healthy idle wait must not trigger rendering. Keep satellite delivery unchanged. Prefer render-on-request (a viewer or assistant asking for Today wakes the outpost through the waiter) over detecting every local change; local-change triggers only where a cheap signal already exists.

Compare stable content without generated_at while retaining the wire timestamp and meaningful freshness fields. Check hub digest validation before changing any wire digest. Acknowledge explicit refreshes even if identical, advance saved state only after success, retry failed sends and preserve the last good snapshot. Profile slow reads and distinguish cached or partial output from a fresh result.

Done when fixtures prove timestamp-only changes suppress ordinary uploads, meaningful edits propagate, forced heartbeats still work, local changes arrive with no viewer request, and no chat, approval or tool intake depends on an abandoned minute job. Verify installation, upgrade, rollback and repeated install without duplicate jobs. Report end-to-end timings against N1.


N1 findings for this story (2026-12-14): a partial render lists slow reads in `updating` in random order, so either do not push a partial page or order that list; idle-unchanged acceptance also depends on todo e33fb643 (feedback intake files a bug per render).

## Delivery (2026-12-14)

- outpost 0ec32199: the request waiter keeps requestwait.alive fresh while the hub answers; removed when paused under a satellite or stopped.
- bashy 6a2e11eb (muse-wonder) + b9ad90bd (conductor review fix): `today push --scheduled` (now what `today install` registers) and `ui push --default --scheduled` skip their render while the marker is fresh (< 90 s); Today keeps a 20 m floor behind the 15 m heartbeat, views a 15 m floor; the stable digest also ignores the `updating` list. Plain `today push` (the waiter's today wake) and `--heartbeat` never skip. A stale or missing marker (legacy hub, waiter stopped) brings the minute jobs back unchanged.
- Open for acceptance: idle-unchanged end to end needs p1 todo e33fb643 (Sprint 851 intake files a bug per render); measured in N6 on the gate host.
