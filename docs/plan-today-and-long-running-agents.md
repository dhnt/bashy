# Plan: Today and long-running agents

Status: planned 2026-12-27 at the owner's request; no code before the owner says go.
Spec for the sprint of the same name. The board holds the live state.

## Goal

The person runs their team from Today, and an agent that works for many hours
stays as reliable as a fresh one.

## What is already done (2026-12-27)

- After a shortened, cleared or resumed conversation, a sprint manager or
  supervisor gets its seat, goal, deadline and directives back from the board
  (todo df9316e8414a, chain-of-command A-159).
- Today keeps unsent words, types into a terminal from a phone, and says when
  the assistant is signed out (today-chat A-166 to A-169).

## Stories, in order

| Order | Story | Why here |
|---|---|---|
| 1 | Team page: who reports to whom, with Change | the page has no way to pick the assistant today |
| 2 | Chat: forms, then secrets, then views (473318a20ef2) | uses the assistant link of story 1; each slice ships alone |
| 3 | Show how full each session is | needed to decide on a restart |
| 4 | Restart a sprint manager safely | uses the reading of story 3 |
| 5 | Measure on real sprints | decides whether 6 to 8 are built |
| 6 | The same restart for the steward and the assistant | after 5 |
| 7 | Re-planning when the code has moved | after 5 |
| 8 | Restart by itself, and learn from the results | after 5, 6 and 7 |
| any | A test run never touches the person's services (2fb1521ec247) | stopped the owner's page on 2026-12-27; do it early |
| any | The Today judge builds from a fresh copy and says why it fails | cost an hour on 2026-12-27 |
| any | Hosted service: four end-to-end tests with no known cause | tracked in the private service repository |

Stories 1 and 3 touch different modules and can run side by side. Two builders
at most.

## Decisions of the owner (2026-12-27)

- Restart the role from the board; no summarizer of our own.
- It covers the supervisor, sprint manager, steward, personal assistant and a
  site's on-duty genie, if one runs that long.
- It is part of the self-improving loop, and other signals than size may
  trigger it.
- Sprint managers re-plan from time to time. The supervisor decides, because
  it costs, and is a premium model with good reasoning.
- Assistant, steward and sprint managers can be changed on the Team page; at
  first only on the computer. A phone shows them.

## Rules that keep it safe

- A spent time budget means stop or decide. It never causes a restart, and a
  restart never moves the deadline.
- One holder at a time: stop, prove stopped, start, hand over.
- Workers keep running while their manager restarts.
- An approval counts only by its record, never because a note says so.
- Contract first for each story: `shapeware/today-chat`, `chain-of-command`.

## Prior art

The research with sources is summed up in todo 83b91f83240d and in the story
notes; 473318a20ef2 carries its own. Only ideas are taken, no code.

## Not in this sprint

A summarizer, vector memory, a model as judge, changing roles from a phone,
nested forms, files in forms.

## Overlaps

- 992 (fits a small computer) owns memory, disk and process limits.
- 991 (Windows) owns Today on Windows. Restarting a manager is not supported
  on native Windows yet; story 4 says so and refuses clearly.
- 984 owns the speed of the test suites.
