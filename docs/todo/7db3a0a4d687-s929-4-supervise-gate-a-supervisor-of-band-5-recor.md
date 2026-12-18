---
id: 7db3a0a4d687
kind: feature
title: 'S929.4 supervise gate: a supervisor of band 5 records judge, test level and hard stop before handoff'
seq: 4811
status: done
priority: p1
labels:
    - workflow
created: 2026-12-18T20:48:57.441057Z
assignee: pool-26yp43evdscq2jul
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Bounded auto evolve: bounded kinds, a size check and bounded sprints (MVP)'
closed: 2026-12-18T21:59:43.721417Z
closed_by: pool-26yp43evdscq2jul
submitted_by: pool-26yp43evdscq2jul
submitted: 2026-12-18T21:46:51.125579Z
---

Owner rule (2026-12-18): the auto evolve workflow always runs a bounded sprint, reviewed before handoff by a supervisor of a high band. Reviewed 2026-12-18 (Sprint 929 supervisor review); rewritten as what remains, and split: the hard stop is S929.5.
The review the supervisor does, for every story (owner, 2026-12-18): (i) inspect the code and never assume, so nothing is repeated or reinvented and the story is written as what remains; (ii) cut to KISS/MVP, splitting stories so the sprint implements only the minimum working feature, each advanced feature filed as a backlog todo that passes another review before it is built; (iii) follow best practice and common convention, and research the state of the art for anything uncertain. Its three outputs: (a) the stories triaged, prioritized and re-scoped; (b) the spec defined for cost, tests and judge; (c) the master execution plan and handoff notes.
Inspected, and already built: 'bashy sprint supervise' needs a supervisor lease and refuses to dispatch without --trims, --estimate with a measured basis and --brief; it records them on the card thread, hands the sprint to a manager of --band, keeps acceptance with the reviewer, and after the end requires --cleanup and --follow-up (yoke/pkg/weave/sprint_supervise.go). The steward's supervise duty leases the supervisor (bashy/internal/agentos/supervise_duty.go).
What remains: (1) the duty asks the pool for a supervisor at band 4, the same band as the manager it leases; (2) nothing records who judges, what level of test is owed, or a hard stop; the estimate is text.
Change (just enough): (1) the supervisor band becomes a setting in the supervision limits, default 5 (L5 already means "manages sprint managers"); (2) supervise also requires --judge (who reviews; never the doer), --tests (unit, integration or e2e) and --max (the hard stop, a duration), refuses dispatch without them naming the missing flag, records them on the card with the trims and estimate, and puts all three in the handoff message to the manager.
Acceptance: unit tests: the duty requests band 5 by default and the configured band when set; supervise without --judge, --tests or --max is refused with the flag named; with all six inputs it dispatches, the card thread carries them and the handoff message states the judge, the test level and the hard stop; a sprint already dispatched resumes as today.
Tests: unit (yoke/pkg/weave, bashy/internal/agentos, yoke/pkg/ask). Judge: one short review by another vendor. Size: 2 points.
Not in this item: the hard stop itself (S929.5); the lock on those fields, the refusal to add a story to a running sprint, the default table for the test level, and a per-story review record checked by the gate (all S929.4b).
Prior art: inside bashy, the verbs above and docs/workflow-chain-of-command.md. Outside, a fixed scope with a separate acceptor is common practice (fixed-price contracting sets acceptance before work starts); from memory, not a fresh search. Pitfall: the doer choosing its own judge or bar.
Design: docs/sprint-929-master-execution-plan.md
