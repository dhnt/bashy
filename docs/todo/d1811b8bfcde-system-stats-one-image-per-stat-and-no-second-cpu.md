---
id: d1811b8bfcde
kind: bug
title: 'System stats: one image per stat, and no second CPU, memory and disk block'
seq: 5128
status: done
priority: p1
labels:
    - ui
created: 2026-12-23T22:38:56.973844Z
assignee: zcode-glm-5.4
sprint: 968
sprint_id: 0ee03783-2440-5f4f-94f5-1ee875e41726
sprint_title: 'Sprint board: clear system stats, one image each'
points: 2
closed: 2026-12-24T06:55:26.460553Z
closed_by: claude-44adbcd5
submitted_by: zcode-glm-5.4
submitted: 2026-12-23T23:19:30.036577Z
---

Owner, 2026-12-23: "use only one image to show the numbers instead of two, it is ugly", and "also remove the duplicate stats for" cpu, memory and disk.

Causes, found by drawing the real part with real readings:
- `BashyGauge.create` in yoke `pkg/webconsole/artifact/stats.js` always puts a 16 px icon beside the label, then draws a second graphic below it: the arc dial for a percentage, a large number for a count. The speed and revs icons are themselves small dials, so a dial sits above a dial. The rows differ in height and the grid ends in a blank cell.
- `renderSummary` in `artifact/board.js` draws cpu, memory and disk again in `#bd-summary`, from `d.resources`. The gauges above already show CPU, memory free and disk free, so one page says "37% memory" and "63% memory free" for the same reading.

Wanted:
1. One graphic per stat, with the number in it. Percentages keep the arc dial and lose the icon. Counts are one plain large number with no icon. Same height and number baseline in both rows.
2. No blank cell in the grid at any width.
3. `#bd-summary` no longer shows cpu, memory or disk. Its other cells (sprints, runs, needs steward, in flight, todos, median eta) stay.
4. Alarm and review lights keep their one icon: they have no second graphic. The route lights in `sprint.js` use the same `BashyGauge.create` and stay as they are.
5. Remove icon paths and code nothing uses any more.

Keep: one shared part, no page copy; the record from `bashy steward gauges --json`; label, `aria-label`, title, click to detail, colour by level, compact mode, and the `data-gauge` attributes the tests read.

Prior art: the part exists; this only removes from it. A stat tile with one figure and one label is the usual dashboard form. No library, no new security surface.

Tests, failing before the change: each non-light gauge holds exactly one graphic; `#bd-summary` has no cpu, memory or disk. Existing tests that read these: `assets_test.go`, `steward_dom_test.go`, `board_needs_dom_test.go`, `console_dom_test.go` (about line 1430), `board_collapse_dom_test.go`. Before and after pictures: wide and narrow, light and dark.
