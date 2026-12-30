---
id: 5471494ed9bd
kind: task
title: Merge the reviewed repairs that wait, one at a time
seq: 1798146216
status: done
priority: p0
created: 2026-12-28T13:16:16.650461Z
assignee: claude-opus5.6
sprint: 997
sprint_id: 198307fa-c116-54cd-8718-04b1a873bf51
sprint_title: Release v1.0.0-rc.64
closed: 2026-12-29T23:24:26.035626Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T23:17:59.088474Z
---

Plan: docs/plan-release-rc64.md, step 1. Only repairs with a written review that accepts them. The list is in the private hand-off notes, not here. Each is checked again on the present main, squashed, with neutral texts, and its tests pass before the next one. A repair without a finished review waits for the next release.

Added 2026-12-28: the coordinator has the list, the order and the conditions. 11a6098015d0 (Sprint 996) needs a run on Linux and on Windows before its merge.
