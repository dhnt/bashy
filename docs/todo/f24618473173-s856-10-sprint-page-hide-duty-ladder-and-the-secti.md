---
id: f24618473173
kind: enhancement
title: 'S856-10 Sprint page: hide Duty Ladder and the sections under it (Leaderboard, panels)'
seq: 4330
status: done
priority: p1
created: 2026-12-13T19:06:52.936964Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-13T19:38:47.486494Z
closed_by: claude-fable5.2-s856
---

Owner 2026-12-13: never uses the Duty Ladder section or the ones under it on the sprint view; remove for now. The sprint view keeps, in this order: Needs you, stats (the summary; important for watching CPU and disk), sprints, runbooks, runs. Nothing else by default.

Hub sprint page (S856-7): the same five sections; Duty Ladder, Leaderboard and the panels are not part of it. Local /sprint/ page (yoke/pkg/webconsole/artifact/board.html, from the Duty Ladder heading down to bd-panels): hidden by default, code and data routes kept so shaping can bring them back. If CPU and disk are drawn in a panel below Duty Ladder today, move that reading into the stats section. Update board_collapse_dom_test.go and siblings for the new default; run the DOM tests on the gate host, never the dev box. Spec: docs/plan-faces-and-promotion-2026-12.md.
Owner note, same day: the information in the hidden sections stays available as a command when asked for (workspace and disk usage, resource claims, duty ladder, leaderboard). The worker lists section -> command with --json; a section with no command is a gap to file, not to build here.
