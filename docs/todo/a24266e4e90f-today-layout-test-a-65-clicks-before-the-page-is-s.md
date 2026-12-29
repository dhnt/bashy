---
id: a24266e4e90f
kind: test
title: Today layout test A-65 clicks before the page is still
seq: 1798146264
status: done
priority: p0
created: 2026-12-29T15:13:00.186892Z
assignee: claude-opus5.6
sprint: 999
sprint_id: 511dd2e7-adb5-572a-8fb3-2d5b9600fcf4
sprint_title: Today chat fixes and the Team page
closed: 2026-12-29T16:32:20.647134Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-29T16:32:19.986173Z
---

TestTodayClosePanels (yoke pkg/webconsole, contract today-chat A-65). Cause, 2026-12-29: the test sets the window to 390 wide and clicks 'Close chat' at once, while the page still moves; the click lands beside the button. Linux, step markers: main acb259da 8 of 40 red, candidate cf1db649 5 of 40, all at this step. Class: test fault; same kind as 75809aa8. Repair: wait until the button keeps its place; with it 80 of 80 green, without it 13 of 80 red.
