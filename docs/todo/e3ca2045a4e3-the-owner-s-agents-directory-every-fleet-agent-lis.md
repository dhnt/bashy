---
id: e3ca2045a4e3
kind: feature
title: 'The owner''s agents directory: every fleet agent listed and queryable under the owner''s dhnt.io agents view'
seq: 4153
status: todo
priority: p1
labels:
    - fleet
    - steering
    - vendor-assistants
created: 2026-12-12T04:43:11.284754Z
sprint: 887
sprint_id: eb2c78d2-dbf4-5a32-b82b-010358fda863
sprint_title: 'Reached through a vendor assistant: a task addressed to a member''s agent is claimed and answered'
---

G8. Owner 2026-12-11: all agents/assistants available and queryable under the owner's dhnt.io/agents. Owner-private view backed by the fleet registry (terminal agents, desktop apps, vendor assistants), with role, front end, liveness and the steering channel; the hub stores relationship data only (references, not content). CLI first (bashy agent list --json), the view second. Design: docs/design-agent-ui-portal.md, section 'Steering contract across the owner's fleet' (owner 2026-12-11: every agent of one owner registers in the bashy fleet, is queryable under the owner's dhnt.io agents view, and is steered through meet/chat rooms, not tty sessions). Tests on the gate host with fake vendor clients; KISS, no new verb where one fits; errors name cause and fix.
