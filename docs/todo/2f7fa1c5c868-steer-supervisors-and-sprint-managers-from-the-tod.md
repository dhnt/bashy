---
id: 2f7fa1c5c868
kind: bug
title: Steer supervisors and sprint managers from the Today chat, and see their answers there
seq: 1798146062
status: done
priority: p1
labels:
    - today
created: 2026-12-25T20:59:51.044946Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Today: a steady page, live updates, and chat on the hosted page for every owner'
closed: 2026-12-25T23:10:54.035556Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-25T21:49:09.342541Z
---

Owner, 2026-12-25: "we did not achieve the goal for the last sprint that I could use today/chat to steer supervisors/sprint managers." Sprints 975 and 976 were closed without this being tried.

Root cause (product gap, read in the code): 1) the chat runs a one-off agent with only the message and a short memory (yoke pkg/meet promptAt, runRelayDMTurnResult); it is never told that it is the assistant, who runs which sprint, or how to pass an instruction on. 2) The page sends to the assistant seat only and has no way to choose a supervisor or manager. 3) No answer from a manager or supervisor returns to the chat. 4) A seat is shown as lapsed while its session is live, and the supervisor of a sprint is not a seat in the team record, so there is no address. 5) The acceptance checked only that a message gets an answer.

First story of the sprint. The rule, the cases and what not to build are in docs/sprint-986-master-execution-plan.md, story 1.

Owner's closing test, 2026-12-25: "I start a session on today and you could handoff your supersion to that new session started from today. and I could go from there and start a new wave of sprints". Cases 15 to 19 in the plan. The sprint closes only after this has worked for the owner.
