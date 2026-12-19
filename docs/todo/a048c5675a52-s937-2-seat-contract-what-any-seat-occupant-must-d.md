---
id: a048c5675a52
kind: story
title: 'S937.2 Seat contract: what any seat occupant must do, with a judge that a supported CLI agent and the CrewAI agent both pass'
seq: 4899
status: done
priority: p2
labels:
    - steward
reporter: operator
created: 2026-12-19T16:24:40.024605Z
assignee: pool-wziypnaurcychajg
sprint: 943
sprint_id: 5c2258e9-e0cf-5a91-be26-2fd81cffc1f5
sprint_title: 'A framework agent holds a deputy seat, and one kb page gets any framework in: the two stories Sprint 937 returned, re-reviewed'
depends:
    - 89f810e91ee8
points: 2
closed: 2026-12-19T21:53:35.996684Z
closed_by: pool-wziypnaurcychajg
submitted_by: pool-wziypnaurcychajg
submitted: 2026-12-19T21:30:04.05316Z
parent: 852d9374d065
---

Requirement 852d9374d065, goal g2. Returned unstarted from Sprint 937 and re-reviewed 2026-12-19 against the owner's three rules for managing agents (inspect bashy first, bashy is all you need, KISS and MVP).

What inspection changed. The story asked for new assertions for a time-limited deputy and a contract check run against two occupants on the gate host. Most of that exists:
- yoke `pkg/steward/deputy_test.go` already proves, as unit tests: four in-scope acts are real journal mutations; cross-scope and steward-only acts fail; a stale or zero epoch never falls through; expiry and revoke fence; self-judging fails; an unknown, retired or reused label gets no grant; a corrupt journal is rejected.
- The chain-of-command contract (`bashy/shapeware/chain-of-command/CONTRACT.md`, 68 assertions) does not mention a deputy at all. Its launcher can cite a Go test by name, as assertions A-59 to A-68 do.
- So the supported-CLI half of the old story is already proven by tests; what is missing is that the contract says so, and the one case that is new: the occupant is an agent built with a framework.

What remains, and nothing more:
1. Contract first: the rule in plain words (what any occupant of a deputy seat may and may not do, and that it holds whatever tool the occupant is built with), and one assertion per case citing the existing tests. No new test where one exists.
2. One assertion for the framework occupant, from what story 1 (the probe) found: if the probe worked, its run becomes a repeatable check (a skill-script target in `examples/crewai-crew/dag.md`, plain bashy, fake model, offline); if it did not, the case goes in the contract's "Not yet asserted" section with the filed todo, and this story is the contract citations alone.
3. No change to seat behaviour. No contract check run against two occupants. No container.

Must keep working: assertions A-01 to A-68; `bashy dag -f shapeware/chain-of-command/dag.md test` on a claimed gate lane passes with the new ones.

Judge: reviewed by the supervisor. It states who may act with a steward's delegated authority.
