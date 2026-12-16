---
id: 5fb03ac38bfc
kind: story
title: S902.5 Flow numbers per story, a daily line from the steward, run time limits read from them
seq: 4641
status: todo
priority: p1
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T04:35:59.250114Z
sprint: 902
sprint_id: 8586785d-6077-51a8-b301-870fa0ab49c9
sprint_title: 'Work flows at the speed an outpost can verify: flow settings with shipped defaults'
---

See docs/plan-flow-settings.md, story S5.

## The simple check: read it off the log (owner, 2026-12-16)

"No idling, effective communication and other inefficiencies can be measured easily by just looking at the logs."

Done once by hand on 2026-12-16 from the sprint cards' own event lines (time, who, kind, text), with nothing else read. This story makes it a command any steward, manager or person can run on any sprint or on all of them, and the source of the hourly numbers. Definitions used:

| Measure | From the log |
|---|---|
| idle | time in gaps longer than 15 minutes between events while the sprint is running, and as a share of elapsed time; the longest gap |
| nobody holding it | time between a lease being released and the next one taken |
| stalls acted on | stall flags followed within 10 minutes by a handoff or a new holder, over all stall flags |
| answer time | time from a blocker or question to the next entry by someone else |
| repeated messages | entries whose text repeats an earlier one |
| card churn | edits to the goal or acceptance while running |
| review wait | submit to accept, per story; submitted and not yet accepted |

First reading (UTC, sprints of 2026-12-15 conducted directly, then 2026-12-15/16 under a steward and managers):

| Sprint | Elapsed h | Idle % | Longest gap min | Nobody holding min | Stall flags | Acted on | Slowest answer min | Repeats | Submitted | Accepted |
|---|---|---|---|---|---|---|---|---|---|---|
| 882 | 0.3 | 0 | 9 | 13 | 0 | - | - | 2 | 2 | 2 |
| 883 | 0.1 | 0 | 4 | 4 | 0 | - | - | 2 | 1 | 1 |
| 884 | 0.4 | 0 | 8 | 11 | 0 | - | - | 3 | 1 | 1 |
| 886 | 10.3 | 87 | 345 | 537 | 0 | - | - | 18 | 5 | 5 |
| 887 | 9.8 | 91 | 300 | 304 | 20 | 0 | - | 2 | 0 | 0 |
| 890 | 9.8 | 94 | 327 | 328 | 15 | 1 | - | 3 | 1 | 0 |
| 895 | 10.2 | 67 | 328 | 329 | 6 | 1 | 133 | 6 | 5 | 4 |
| 896 | 9.7 | 91 | 229 | 555 | 13 | 0 | 2 | 13 | 4 | 0 |
| 897 | 8.3 | 85 | 90 | 118 | 20 | 0 | - | 7 | 3 | 1 |
| 898 | 2.5 | 66 | 45 | 17 | 1 | 0 | - | 0 | 8 | 0 |
| 899 | 4.3 | 26 | 26 | 16 | 12 | 3 | - | 1 | 1 | 0 |

Known weaknesses of the hand version, to fix in the command: a worker building quietly for 40 minutes reads as idle (Sprint 885), so file changes and run-log activity must count as events; comments added to a card after it closed stretch its elapsed time (Sprint 889); "nobody holding" counts the normal hand-back for review.

Acceptance addition: the command reproduces this table from a recorded board log fixture, and a quiet but working stand-in worker is not counted as idle.
