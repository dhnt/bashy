---
id: a048c5675a52
kind: story
title: 'S937.2 Seat contract: what any seat occupant must do, with a judge that a supported CLI agent and the CrewAI agent both pass'
seq: 4899
status: todo
priority: p2
labels:
    - steward
reporter: operator
created: 2026-12-19T16:24:40.024605Z
depends:
    - 89f810e91ee8
points: 5
parent: 852d9374d065
---

Requirement 852d9374d065 · g2 · after g1. Contract first on shapeware/chain-of-command. Extend existing authority coverage with an assertion per case for a time-limited deputy on one synthetic sprint. Reuse identity and HITL protections for people, vendor sessions, dispatched agents and services. No changes to seat behavior.

On a claimed gate sandbox run bashy dag -f shapeware/chain-of-command/dag.md test against a supported CLI and the registered CrewAI agent. For each, show steward-only grant to the actual instance, live seat under current epoch, resource health via bashy steward dashboard --expand resources,utilization and a scoped decision in the journal by that occupant. Refuse wrong holder, other sprint, expired, revoked and stale grants. Show escalation to a separate authorized fixture decision maker and refusal of self-approval. No live authority. A dashboard read alone cannot prove occupancy. Deputies expire by TTL, steward liveness is separate. File gaps without changing product behavior. Missing required proof blocks that case. Submit assertions, revisions and results together for supervisor review.

Returned to backlog at Sprint 937 close (2026-12-19, box end), not started. Missing proofs: chain-of-command contract assertions first (time-limited deputy on one synthetic sprint: grant to the actual instance, live seat at the current epoch, steward dashboard --expand resources,utilization, a scoped journal decision via steward act by the occupant; refusals for wrong holder, other sprint, expired, revoked, stale epoch; escalation to a separate fixture decision maker, no self-approval), then bashy dag -f shapeware/chain-of-command/dag.md test for a supported CLI and the CrewAI agent. Open design point for the next manager: the occupant acts as an instance (principal.SelfInstanceUUID from BASHY_PRINCIPAL/BASHY_INSTANCE_UUID); a launched agent gets its instance at launch, so the grant needs the launched instance (instance open + resume, or grant after launch). The CrewAI crew would need an allowlisted registered command for the act (CREWAI_CREW_TOOLS), no product change. Note: the fence worker gets only PATH/VIRTUAL_ENV, so identity env must be passed explicitly as crewai-crew.bsh does.
