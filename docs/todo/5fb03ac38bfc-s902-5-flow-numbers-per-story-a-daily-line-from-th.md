---
id: 5fb03ac38bfc
kind: story
title: S902.5 Flow numbers per story, a daily line from the steward, run time limits read from them
seq: 4641
status: todo
priority: p0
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

## Use and fix the tools that exist; no ad hoc scripts (owner, 2026-12-16)

"When checking the real work of agents, there should be bashy tools for the support, using OTel and other data, instead of ad hoc scripts created by the agents on a whim."

Inspected: the tools largely exist, and the assistant wrote two scripts that day without looking.

| Need | Existing tool | What it gave on 2026-12-16 | Gap |
|---|---|---|---|
| is each agent producing | `bashy agent` (`--json`: last_progress, age, health, health_reason) | Sprint 905's worker "healthy, last progress 07:06" after an hour with nothing produced; Sprint 907's worker "last 06:57" though it submitted at 07:11; no rows for Sprints 899, 906, 903 | a lease checkpoint counts as progress; a submit, a commit and a changed file do not; some seats are missing |
| what is the machine short of | `bashy resource pressure status|evaluate|alerts` | "warning: disk 86% used", advisory mode | it did not act or alert while the pool refused workers at 98%; the assistant cleaned by hand |
| who is waiting for a lane | `bashy resource queue` | empty | managers held lanes by claim and by message, not through the queue |
| where a run spent its time | `bashy otel why-slow`, `bashy otel cost` | 502 and no data | Sprint 906 |
| a sprint's accounts and competing work | `bashy sprint monitor` | works | |
| a worker's own output | `bashy weave log`, `bashy chat timeline` | works | |

So this story adds no new command. It makes `bashy agent` answer the question: last_progress is the last OUTPUT (changed file, commit, submit, note, answer), with its kind shown; a heartbeat alone is "alive, not producing"; every leased seat and every session has a row; a `--why` detail lists the events; the totals give stories closed per hour, the oldest submitted story and the oldest unanswered question. The per-sprint table of the simple check becomes a view of the same data. Events come from the OTel stores once Sprint 906 records them, and from the board until then.

Guidance to ship with it: to check agents' work, run `bashy agent`; to check the machine, `bashy resource pressure`; an agent may still write its own script for something bashy does not do out of the box. The rod, not the fish (owner, 2026-12-16): the advice is to make that script reusable by registering it with the command verbs (`bashy commands add NAME --set script=... --set effects.0=read`, then `commands set`, `show`, `verify`, `rm`), so the next agent finds and runs it, by name and over MCP, in place of writing another. A script that recurs is then the evidence for building it in (three strikes). Done for the hand script of this story: registered on the dev box as `sprint-flow N [N...]` on 2026-12-16; it is the interim tool until `bashy agent` answers the question.

Acceptance addition: on a recorded fixture of that day, the tool reports Sprint 905's worker as not producing for an hour, Sprint 907's as submitted at 07:11, and lists all five leased seats.
