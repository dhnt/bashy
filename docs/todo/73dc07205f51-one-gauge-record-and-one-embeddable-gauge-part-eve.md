---
id: 73dc07205f51
kind: feature
title: 'One gauge record and one embeddable gauge part: every dashboard item is a gauge, reused by other tools with no duplicate'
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

OWNER, same day: the gauge is the embeddable UI for other tools, reusable, with no duplicates. So:
- One part, in the shared web kit that the other pages already load: a gauge element that draws one record, and a gauges element that draws a list from a URL or an inline list. It carries the images for the cue set, light and dark, with no external script or font. The Steward app, /sprint/ and the today page embed this same part; none keeps its own gauge code. The Sprint 874 stats part becomes a thin use of it or is removed.
- One record for every tool: the gauge joins the view document catalog of Sprint 856 beside fields, table, list, text, diff and actions, so any tool whose --json result carries gauge records gets the same drawing through bashy ui on every surface (terminal text, web, the generic MCP view), with no per-tool view code.
- One place for the cue set and its images; adding a cue is one entry there.
Check first where the shared kit lives (bashy examples/desk/kit, yoke pkg/webconsole/artifact) and what Sprint 856 delivered; if the view document is not there yet, deliver the part and the record here and file the catalog entry as a todo on Sprint 856.
Acceptance adds: one gauge implementation in the tree (a test fails on a second); the same fixture list renders in the Steward app and in /sprint/; bashy ui draws a tool result carrying gauge records in the terminal.
