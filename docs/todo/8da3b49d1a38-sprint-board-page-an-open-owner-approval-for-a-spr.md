---
id: 8da3b49d1a38
kind: bug
title: 'Sprint board page: an open owner approval for a sprint is hidden in the planning panel and its sprint row says waiting on nobody'
seq: 4902
status: todo
priority: p1
created: 2026-12-19T17:05:32.541243Z
---

Owner, 2026-12-19: an approval request for Sprint 937 was open and addressed to the owner, and the owner could not see it on the sprint board page.

Reproduced on the owner's open page with the live browser (read-only). The request is in the page's data and in its DOM, but not on screen:

1. The "Needs you" list (`#bd-needs`, 11 requests) sits inside the planning panel (`#bd-plan`), which is hidden until "Plan with me" is pressed.
2. The box that is on screen (`bashy-needs`) reads "137 URGENT, Sprint #385 is overdue ... and 136 more". It counts overdue sprints and other items together with requests, so one new request for a decision changes nothing a person would notice.
3. The list is oldest first; the new request was the 11th of 11, below triage items three days old.
4. The row of Sprint 937 in "Work in flight" reads "Waiting on nobody" while an open request to the owner names that sprint (`waiting_on` in yoke `pkg/board/work.go`).

The CLI shows it correctly: `bashy sprint show 937` prints "NEEDS YOU: 1 open request".

Root cause: product defect in the page (yoke `pkg/webconsole/artifact/board.js` and the work panel). An owner decision that blocks a sprint is not shown where the owner looks.

Wanted, smallest form: a sprint with an open request to the owner shows it on its own row ("Waiting on you: TITLE", with the answer control or a link to it); and open approval and decision requests are visible without opening the planning panel, newest or blocking first. The worker decides the layout within the existing parts; no second needs list.

Must keep working: answering a request from the page (signed-in owner only); triage and upgrade items still listed; a request the delegate is still handling is not shown as waiting on the owner.

Tests: the existing board DOM tests (`board_needs_dom_test.go`), on the gate host only.
