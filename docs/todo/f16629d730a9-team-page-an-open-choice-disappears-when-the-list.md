---
id: f16629d730a9
kind: bug
title: 'Team page: an open choice disappears when the list refreshes'
seq: 1798146253
status: done
priority: p2
labels:
    - today
created: 2026-12-29T11:56:55.631278Z
assignee: claude-opus5.6
sprint: 999
sprint_id: 511dd2e7-adb5-572a-8fb3-2d5b9600fcf4
sprint_title: Today chat fixes and the Team page
closed: 2026-12-29T16:32:05.882582Z
closed_by: claude-opus5.6
---

Found 2026-12-29 because TestTeamChainInBrowser failed in two of three full runs and passed alone. Cause: product defect since yoke 1efecc11. Pressing Change while a list was still loading (after a change, or at the 15 second refresh) opened the choice in a row that the redraw then threw away, so nothing showed and refreshing stopped. Fix: the open row is kept. Contract: chain-of-command A-165. Test: TestTeamChoiceSurvivesRefresh.
