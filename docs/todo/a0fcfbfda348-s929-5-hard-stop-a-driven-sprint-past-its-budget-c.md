---
id: a0fcfbfda348
kind: feature
title: 'S929.5 hard stop: a driven sprint past its budget closes in a good state and wakes the supervisor'
seq: 4813
status: done
priority: p1
labels:
    - workflow
created: 2026-12-18T21:05:18.889099Z
assignee: pool-26yp43evdscq2jul
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Bounded auto evolve: bounded kinds, a size check and bounded sprints (MVP)'
closed: 2026-12-18T21:59:54.108606Z
closed_by: pool-26yp43evdscq2jul
submitted_by: pool-26yp43evdscq2jul
submitted: 2026-12-18T21:56:48.740392Z
---

Owner rule (2026-12-18): a sprint over budget is closed, in a good state, and the supervisor plans a new sprint with new stories from the current goal. Split from S929.4 at the Sprint 929 supervisor review: it is a different part of the code (the drive loop and the close) and each half is about half an hour of agent work; no new scope.
Inspected, and already built: the time-box has a start and a cutoff, and the cutoff is by design a decision point, not a stop (yoke/pkg/weave/weave_story_box.go; a 2-hour box stood 69 hours overdue on 2026-12-18); 'bashy sprint drive' takes a sprint from backlog to done and does not read the cutoff (bashy/internal/agentos/sprint_drive.go); 'bashy sprint end' closes only from a clean state: agents parked, repositories committed, pushed and pinned, every story closed, and with --gate the gate must pass; 'todo edit ID --sprint 0' takes a story off a sprint; 'bashy sprint ping' wakes whoever is responsible.
What remains: nothing acts when the budget is spent.
Change (just enough): the cutoff stays the decision point it is. The hard stop is the --max recorded by supervise (S929.4). When a driven sprint passes it, drive dispatches nothing more, lets running stories finish or yields them, and runs the close: the build and the tests that were green before the sprint, on the gate host; each failure is filed as a todo with the sprint as its parent, never fixed in the closing sprint; done stories stay accepted; unfinished stories are taken off the sprint; the sprint is ended; the supervisor is woken with planned against actual and the list of what was returned. The supervisor creates any new sprint, through supervise.
Acceptance (sandbox on the gate host, stand-in agents, no person; the pattern of the Sprint 880 test): a sprint driven past its hard stop dispatches no further story; its done story stays done; one planted failing test becomes one todo naming the sprint; its unfinished story is back in backlog with no sprint; the card is in done with planned against actual on the thread; the supervisor seat received one wake; no other sprint was created. A sprint with no --max recorded is driven as today.
Tests: limited integration (sandbox, stand-in agents). Judge: one short review by another vendor. Size: 3 points.
Not in this item: an automatic successor sprint, token or dollar budgets, the water mark (S902.7 566ad715).
Design: docs/sprint-929-master-execution-plan.md
