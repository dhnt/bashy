---
id: 81a6db8e6f82
kind: task
title: 'S851.3 triaged-item consumer for bashy itself (L6): a triaged bashy-source issue within the host autonomy level becomes weave work; above it, an A/B/C card'
seq: 4214
status: done
priority: p1
labels:
    - feedback
created: 2026-12-13T03:21:36.968844Z
assignee: claude-opus5.5-s851
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: bashy fixes itself from runtime evidence (L9 + L6)'
closed: 2026-12-14T07:35:31.493292Z
closed_by: claude-opus5.5-s851
---

Problem: outside shaped apps nothing consumes a triaged item (design-autonomous-feedback-loop.md L6). Depends on S849.3 06ef1a85c86b (bashy shapes itself: shape copy -> agent PR -> PR lane -> merge); reuse that route, do not duplicate it.
Change: after RaiseTriage, an item whose component is bashy source is routed by shape autonomy level (yoke/pkg/shape/autonomy.go): auto -> weave add --from-todo; approve -> ask card with options, recommendation and default; observe -> decision log line only. The worker brief requires a recorded root cause (CLAUDE.md root cause before fix); merge only through yoke/pkg/sdlc PR lane, postmerge auto-revert stays authoritative.
Acceptance (sandbox, fake owner): fixture p0 issue at auto -> one weave item linked to the todo; at approve -> one ask card, no weave item; at observe -> log line only; a PR without a root-cause section is refused by the brief check.

Addendum (owner, 2026-12-13): KISS/MVP is part of the fix agent's brief. The brief says to make the minimal change that closes this item, with no refactors, no new features and no extra stories. Anything else it notices goes in as a backlog todo. Review rejects a change whose diff reaches beyond the item, and the change is redone smaller. Acceptance adds: the brief contains the rule, and a fixture over-scoped diff is rejected with that reason.

Plan (2026-12-13): story 3 (act) of docs/sprint-851-master-execution-plan.md. The over-scope rejection uses the brief rule (7c61e354) and review for the MVP; the computed spree check (413d3d0b) is backlog, so the fixture over-scoped diff is rejected by review with the reason recorded.
