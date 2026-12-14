---
id: 73dc07205f51
kind: feature
title: 'One gauge record: every dashboard item is a gauge with a cue, a value, a level and a link to its detail'
seq: 4456
status: todo
priority: p1
created: 2026-12-14T23:23:16.09907Z
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decisions in one click, ready for your test, a manager on request, gauges for the rest'
---

Order: first; the other stories build on it. Repos: yoke (pkg/board, Steward app).
Owner 2026-12-14: to make the dashboard portable to the dhnt.io hub later, make everything a gauge, the decisions and ready-for-test items included, each with its own cue or image and a link to details.
Check first what exists: the board panels (bashy-board-v1), the Sprint 874 gauges and lights in the Steward app, the view document of Sprint 856 (dhnt.view/v1, bashy ui, bashy ui push) and the rule that only data travels, with no markup in tool output.
Change: a panel 'gauges' on bashy steward dashboard --json: an ordered list of records with id, cue (a name from a small fixed set: fuel, speed, revs, temperature, disk, odometer, flat-tire, check-engine, service, decisions, ready, review, alarm), label, value and unit or count, level (ok, notice, warning, alert), a one-line text, detail (the panel id or view that the gauge opens) and command (the CLI verb that shows the same). No markup, no layout. The Steward app draws every gauge and light from this list with one renderer and one image per cue; a click opens the detail. The Sprint 874 gauges and lights are moved onto the record with no change in what they show. bashy steward gauges [--json] prints the list for agents, with the terminal rendering as text.
Not in this story: pushing the gauges to the hub. The record is shaped so that bashy ui push can send it later with no change (data only, links relative to the detail panels).
Acceptance: pkg/board tests: each existing gauge and light appears as a record with its level from fixture sources; an unknown cue is refused; the app renders from the list alone (component test with a fixture list). No per-gauge view code is left in the app.
