---
id: ed2945e6ca0e
kind: feature
title: 'F2.5 bounded kinds: only kinds on the list (default bug) start a fix unattended'
seq: 4810
status: done
priority: p1
labels:
    - fabric
created: 2026-12-18T20:12:06.173288Z
assignee: pool-26yp43evdscq2jul
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Bounded auto evolve: bounded kinds, a size check and bounded sprints (MVP)'
closed: 2026-12-18T22:03:49.719482Z
closed_by: pool-26yp43evdscq2jul
submitted_by: pool-26yp43evdscq2jul
submitted: 2026-12-18T22:02:04.576892Z
---

Reviewed 2026-12-18 (Sprint 929 supervisor review). The story as first written repeated what Sprints 879 and 880 built; it is rewritten as what remains.
Owner rule (2026-12-18): auto fix only what is inherently bounded. Bugs and runtime errors mostly are; features are not.
Inspected, and already built: the steward triage duty gives each untriaged item one outcome, fix (priority and points set), park, known or reject (bashy/internal/agentos/triage_duty.go; docs/plan-steward-triage-duty.md); a parked item is promoted on its second sighting (yoke/pkg/issue/intake.go); stop rules decide what supervise may start: priority floor, depth cap, root budget in sprints, three failed fixes go to the owner once (supervise_fixes.go canFix; ask.SupervisionLimits in yoke/pkg/ask/supervise.go, set in approve-rules.yaml); a finding made during a fix returns to intake with its parent and depth and is never added to the running sprint.
What remains: no stop rule looks at kind. A triaged fix of kind feature at p1 starts unattended like a bug. The older route for bashy-source reports (routeSourceTodo, yoke/pkg/shape/triage.go) queues a fix at level auto without looking at kind either.
Change (just enough): SupervisionLimits gains kinds, the kind words that may start unattended, default [bug]; canFix requires the item's kind to be in it; routeSourceTodo applies the same list before it queues a fix at level auto, and otherwise logs the decision and queues nothing. The owner widens the list in approve-rules.yaml.
Acceptance: unit tests: a triaged fix of kind bug at p1 passes canFix and one of kind feature does not; with kinds set to [bug, feature] the feature passes; a bashy-source report of kind feature at level auto queues nothing and logs why; the Sprint 880 sandbox test still passes unchanged.
Tests: unit (bashy/internal/agentos, yoke/pkg/ask, yoke/pkg/shape). Judge: one short review by another vendor, since this changes what starts with no person. Size: 1 point.
Not in this item (F2.5b): a severity word, grading by a rule file, removing the automatic p0 on runtime reports, the written meaning of the levels, an actionable flag (triage already chooses fix or park).
Design: docs/sprint-929-master-execution-plan.md
