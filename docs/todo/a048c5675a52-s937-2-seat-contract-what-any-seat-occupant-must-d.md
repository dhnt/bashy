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
sprint: 937
sprint_id: e22b5c84-fc78-5eea-b89a-176736b08a69
sprint_title: 'CrewAI as a seat-holding agent: any agent framework usable from bashy in minutes (rod, not fish)'
parent: 852d9374d065
---

Requirement: todo 852d9374d065. Depends on S937.1.

Spec first (owner rule 2026-12-16). State in a CONTRACT.md what an occupant of a steward or deputy seat must do, whatever it is built with, one assertion per case: acquire the seat only under an authorization; keep it alive and lose it when it lapses; act only inside its scope; run a duty through bashy verbs (CLI or MCP); record each decision; send anything outside its scope up the approval chain; never approve its own request. Include the cases that must keep working: a person, a vendor-assistant session, a dispatched CLI agent, the outpost's own services.

First read the existing surfaces (bashy/shapeware/chain-of-command, hitl, agent-identity) and the steward code. Add the assertions to the surface they belong to if one fits; create a new `shapeware/seat` surface only if none does, and say why on this story. No behaviour change to the seat is in scope: the contract writes down what the seat already requires. Where the seat does not do what the contract needs, file a todo (known open defects: 718b23da, a2ed03dd, 15cc0c42).

Verification, on the gate host with no person present: `bashy dag -f shapeware/SURFACE/dag.md test` passes with one supported agentic CLI as the occupant and with the CrewAI agent from S937.1 as a deputy scoped to one duty (resource health via `bashy steward dashboard --expand resources,utilization`). An agent decides on the person's behalf in the test. If the change touches yoke pkg/bus, pkg/principal or the bashy front door, run the agent-identity judge too and record its assertion results.

Constraints: the CrewAI occupant is a deputy with a narrow scope and a time box, in the sandbox tier; contract change, code and judge result are submitted together.
