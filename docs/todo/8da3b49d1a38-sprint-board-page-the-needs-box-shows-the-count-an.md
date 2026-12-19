---
id: 8da3b49d1a38
kind: bug
title: 'Sprint board page: the needs box shows the count and the latest of the owner''s open approvals, and sits at the top'
seq: 4902
status: todo
priority: p1
created: 2026-12-19T17:05:32.541243Z
points: 2
---

Owner, 2026-12-19: an approval request for Sprint 937 was open and addressed to the owner, and the owner could not see it on the sprint board page. After seeing the diagnosis the owner narrowed the fix: the current page is fine; (1) the urgent box shows the latest, the count of approvals; (2) that section moves to the very top of the sprint board.

Reproduced on the owner's open page with the live browser (read-only), at yoke origin head:

- The box on screen (`bashy-needs`, `#bd-needs-box`, drawn by `pkg/webconsole/artifact/stats.js` from the `needs` summary record `{count, severity, line}`) read "137 URGENT, Sprint #385 is overdue ... and 136 more". Its count and line mix overdue sprints with requests, so a new approval changes nothing a person notices.
- The "Needs you" list (`#bd-needs`, from `needs_you` in the board record) held 11 open requests, the new approval last; it sits in the planning panel, hidden until "Plan with me".
- In `board.html` the box comes after `bashy-stats`, `bashy-sprint`, `bashy-agents` and the warnings.

Root cause: product defect in the page. The one visible needs box does not say how many requests wait for the owner's decision, nor the newest one.

Wanted, and nothing more:
1. The box states the number of open requests waiting on the owner (approvals and decisions, the same set the "Needs you" list shows) and the title of the newest one, ahead of or in place of the mixed line. With none open it says so. The existing total and severity may stay if they still fit.
2. The box, with the planning panel it opens, is the first thing in the page body, above the gauges.

Keep: one box, one list, the "Plan with me" action, answering from the list (signed-in owner only), the live update when a request arrives or is answered. No change to the "Work in flight" rows or the list order; those were in the first version of this todo and the owner dropped them.

Prefer the data the page already holds (`needs_you`); add a server field only if the count cannot be had from it.

Tests: extend the board DOM tests (`board_needs_dom_test.go`, tag verifydom); they run on the gate host only, never a browser on the dev box. Run what does not need a browser, and say plainly what was not run.

Delivery: yoke only, one commit, trailers `Adhoc: sprint board needs box shows approvals and sits on top` and `Agent: NAME`. No pull request, no push; leave the commit for review by claude-fable5.2.
