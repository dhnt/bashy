---
id: 003144719ced
kind: feature
title: S930.2 no story joins a supervised running sprint
seq: 4855
status: todo
priority: p1
labels:
    - workflow
created: 2026-12-18T23:34:18.160577Z
sprint: 930
sprint_id: a3fea4da-8376-5795-bb23-4c3ebf3fe4fd
sprint_title: 'Bounded auto evolve, second cut: defined triage levels, no story joins a supervised running sprint'
---

Split from S929.4b (e23468d4) at the Sprint 930 supervisor review, 2026-12-18: the one part with a measured need. The auto evolve effort was stopped because sprints grew while nothing closed (todo store, 2026-12-11 to 12-17: 756 opened, 325 closed).
Inspected: yoke/pkg/todo/cli.go links a todo to a sprint in two places (todo add, todo edit --sprint) through LinkSprint, after the PrepareSprint hook weave installs; neither looks at the sprint's state. 'todo add' in a repository joins the most recently created sprint when no --sprint or --no-sprint is given. A supervised sprint carries its plan on the card (weaveStory.Plan, written only at the supervise handoff). No refusal was found (searched yoke/pkg/todo, yoke/pkg/issue, yoke/pkg/weave).
Problem: after a supervisor has reviewed and costed a sprint, any agent can still add a story to it, on purpose or by the default link.
Change (just enough), for a supervised sprint that is running only: an explicit 'todo add --sprint N' or 'todo edit ID --sprint N' is refused, and the error names the fix (file it with --no-sprint and a --parent; the supervisor plans the next sprint). The default link does not refuse: the todo is filed with no sprint and one line on stderr says why. A sprint with no supervision plan, and a supervised sprint still in backlog, behave as today.
Acceptance: unit tests: explicit link to a supervised running sprint is refused with the command named, for add and for edit; the default link files the todo standalone with the notice; an unsupervised running sprint and a supervised backlog sprint still accept the link; taking a story off the sprint (--sprint 0) still works.
Tests: unit (yoke/pkg/todo, yoke/pkg/weave). Judge: tests, and one short review by another vendor. Size: 1 point.
Not in this item (stays on S929.4b): a lock on the reviewed fields (found already true by construction: the plan is written only at the supervise handoff, and 'sprint extend' moves the cutoff, not the hard stop), the test-level default table, a per-story review record.
Design: docs/sprint-930-master-execution-plan.md
