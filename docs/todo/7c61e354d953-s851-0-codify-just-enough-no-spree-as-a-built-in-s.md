---
id: 7c61e354d953
kind: task
title: 'S851.0 codify ''just enough, no spree'' as a built-in standing rule every agent carries: manager briefs, worker briefs and shaping briefs, for every shapeware app'
seq: 4259
status: done
priority: p0
labels:
    - fabric
created: 2026-12-13T09:49:01.10663Z
assignee: claude-opus5.5-s851
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: report, decide, fix, see it (one sprint)'
closed: 2026-12-14T07:34:55.553755Z
closed_by: claude-opus5.5-s851
---

Owner, 2026-12-13: the rule must be part of software shaping, so worker and manager agents alike always follow it. Today it reaches agents only through per-sprint directives or by chance in the KB.md search.

Change (one source, three choke points):
- One short rule text: "Just enough, no spree: the smallest change that closes the item; larger ideas become backlog todos" plus "agents decide technical questions; people get plain-word go/no-go only".
- The text lives once in yoke and cites the kb page.
- weave applySprintDirectives (yoke/pkg/weave/sprint_directive.go) already feeds both the manager session brief (sprint_owner_session.go) and worker item bodies (weave_impl.go). Make it always add a built-in standing-rules block, even when a sprint has no directives.
- The shaping brief (yoke/pkg/shape/helpers.go BriefWithExtra) carries the same line.
- The shipped kb page "Working rules for agents" (bashy/kb/defaults/pages) gets rule 5, "Just enough, no spree", with the spree check verdicts (just enough / a bit much / spree).

Acceptance:
- Unit tests show the block in a manager brief, a worker body and a shaping brief, for a sprint with no directives.
- Existing directive tests are updated for the new built-in block.
- The kb page validates.
- Keep it just enough itself: no new verb, no config.
Design: docs/design-bashy-fabric.md D14/D15.

Plan (2026-12-13): story 4 of docs/sprint-851-master-execution-plan.md. The rule text also covers the autonomous loop's own decisions: an idea or defect never widens the change.
