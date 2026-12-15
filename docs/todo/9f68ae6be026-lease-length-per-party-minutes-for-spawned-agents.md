---
id: 9f68ae6be026
kind: enhancement
title: 'Lease length per party: minutes for spawned agents, schedule period plus slack for pull agents'
seq: 4150
status: todo
priority: p2
labels:
    - fleet
    - steering
    - vendor-assistants
created: 2026-12-12T04:43:09.639579Z
sprint: 887
sprint_id: eb2c78d2-dbf4-5a32-b82b-010358fda863
sprint_title: 'Reached through a vendor assistant: a task addressed to a member''s agent is claimed and answered'
---

G5. The shape lease is 2 minutes (ShapeLeaseTTL, yoke pkg/meet/shape_request.go), too short for agents that run hourly; sprint seat liveness for a pull agent renews on any gateway call from its client. Stall alarm to the supervisor (exists). Design: docs/design-agent-ui-portal.md, section 'Steering contract across the owner's fleet' (owner 2026-12-11: every agent of one owner registers in the bashy fleet, is queryable under the owner's dhnt.io agents view, and is steered through meet/chat rooms, not tty sessions). Tests on the gate host with fake vendor clients; KISS, no new verb where one fits; errors name cause and fix.
