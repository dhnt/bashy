---
id: 003144719ced
kind: feature
title: S930.2 no story joins a supervised running sprint
seq: 4855
status: done
priority: p1
labels:
    - workflow
created: 2026-12-18T23:34:18.160577Z
assignee: claude-fable5.2
sprint: 930
sprint_id: a3fea4da-8376-5795-bb23-4c3ebf3fe4fd
sprint_title: 'Bounded auto evolve, second cut: defined triage levels, no story joins a supervised running sprint'
closed: 2026-12-19T01:44:10.28609Z
closed_by: claude-fable5.2
submitted_by: claude-fable5.2
submitted: 2026-12-19T01:28:52.689199Z
---

Split from S929.4b (e23468d4) at the Sprint 930 supervisor review, 2026-12-18: the one part with a measured need. The auto evolve effort was stopped because sprints grew while nothing closed (todo store, 2026-12-11 to 12-17: 756 opened, 325 closed). Re-inspected the same day at yoke 75954d05 and bashy 699f7a9a; the place for the change is corrected here.
Inspected:
- Every route that links a todo to a sprint already calls one hook, todo.PrepareSprint, which weave sets to prepareTodoSprint (yoke/pkg/weave/sprint_story_link.go): 'todo add' (yoke/pkg/todo/cli.go:477), 'todo edit --sprint' (cli.go:1163) and meet adopt (yoke/pkg/meet/adopt_api.go:355). The hook loads the card and looks only at its story roots, never at its state.
- 'todo add' in a repository takes the most recently created sprint from todo.DefaultSprint (weave's defaultSprintNumber) when neither --sprint nor --no-sprint is given.
- A supervised sprint carries its plan on the card (weaveStory.Plan), written only at the supervise handoff and carried by the baton; 'sprint extend' moves the cutoff, not the hard stop. So the reviewed terms are already locked.
- The hard stop takes stories off a sprint with LinkSprint(it, 0), which does not call the hook.
- No refusal by sprint state exists (searched yoke/pkg/todo, yoke/pkg/issue, yoke/pkg/weave).
Problem: after a supervisor has reviewed and costed a sprint, any agent can still add a story to it, on purpose or by the default link.
Change (just enough), for a supervised sprint that is running only: prepareTodoSprint refuses the link, and the error names the fix (file it with --no-sprint and a --parent; the supervisor plans the next sprint). One check there covers all three routes. For the default link, defaultSprintNumber does not offer such a sprint: the todo is filed with no sprint and one line on stderr says why. A sprint with no supervision plan, and a supervised sprint still in backlog, behave as today.
Acceptance: unit tests: an explicit link to a supervised running sprint is refused with the command named, through todo add, todo edit and meet adopt; the default link files the todo standalone with the notice; an unsupervised running sprint and a supervised backlog sprint still accept the link; taking a story off the sprint (--sprint 0, and the hard stop's return) still works.
Tests: unit (yoke/pkg/weave, yoke/pkg/todo, yoke/pkg/meet). Judge: tests, and one short review by another vendor. Size: 1 point.
Not in this item (stays on S929.4b): the test-level default table, a per-story review record.
Design: docs/sprint-930-master-execution-plan.md
