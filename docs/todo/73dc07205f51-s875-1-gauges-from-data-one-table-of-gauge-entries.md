---
id: 73dc07205f51
kind: feature
title: 'S875-1 Gauges from data: one table of gauge entries, one evaluator, one local file, one part'
seq: 4456
status: done
priority: p1
created: 2026-12-14T23:23:16.09907Z
assignee: codex-18e8febc
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decisions in one click, ready for your test, a manager on request, gauges for the rest'
closed: 2026-12-15T00:20:28.208594Z
closed_by: claude-fable5.2
---

Trimmed by the supervisor 2026-12-14 (KISS, rod not fish). Order: first; stories 2 to 4 are entries in this table. Repos: yoke (pkg/board, pkg/webconsole/artifact, pkg/meet/web), bashy (internal/mcpcard).
What exists (checked): Sprint 874 draws five gauges and the lights in yoke pkg/webconsole/artifact/stats.js with the thresholds and texts computed in JavaScript, one function call per gauge; the view catalog is bashy internal/mcpcard/view.go (dhnt.view/v1, BlockType).
The rod: a gauge is a data entry, not code.
- One table (YAML beside the board package): id, cue (fuel, speed, revs, temperature, disk, odometer, flat-tire, decisions, ready, review, alarm), label, the panel and field it reads, how the value is formed (percent, count, bytes free), the level thresholds, the detail it opens (a panel id) and the CLI verb that shows the same. One evaluator in Go turns the table and the board into records: id, cue, label, value, unit, level (ok, notice, warning, alert), text, detail, command. Adding a gauge is one entry and no code, in Go or JavaScript.
- bashy steward gauges [--json] prints the records; the same list is the gauges panel of steward dashboard --json. The command writes them to one local file under the steward's state directory, schema bashy-gauges-v1 with the generated time, replaced atomically; the steward refreshes it on its tick. The records carry no markup, no home path, no host name, no message or terminal text (a test asserts it), so the file can be posted to the hub later as it is. Posting is not in this sprint.
- One part: a gauge element in the shared web kit that draws a record, one image per cue, a click opens the detail. The Steward window draws all its gauges and lights from the file's records through this part; the per-gauge calls in stats.js are removed, and what the window shows does not change.
- The gauge joins the view catalog as one block type with a text rendering, so bashy ui draws gauge records in the terminal.
Left out, in backlog todo (see the sprint card): gauges on today and /sprint/, the member and visitor facets, mobile and desktop variants.
Acceptance: evaluator tests from fixture sources, one per existing gauge and light, plus an unknown cue refused; the file test (atomic, schema, privacy); a component test that the window renders from a fixture list; grep-level test that stats.js holds no per-gauge threshold; bashy ui prints a gauge record as text. go test ./pkg/board/... and the webconsole asset tests.
