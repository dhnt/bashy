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

## Stories, in order (owner triage 2026-12-27: only what v1.0.0 needs)

| Order | Story | Why here |
|---|---|---|
| 1 | Team page: who reports to whom, with Change (69979bb0fe54) | the page has no way to pick the assistant today |
| 2 | Chat: a form, a secret, a view, then the same on dhnt.io (473318a20ef2) | uses the assistant link of story 1; each slice ships alone |
| 3 | Show how full each session is (a10fb01d8d69) | tells when to restart |
| 4 | Restart a sprint manager that runs too long (b78be10f4c50) | uses the reading of story 3 |
| any | Hosted service: four end-to-end tests with no known cause (192f93a6ee81) | tracked in the private service repository; find the causes before the hosted chat slice is tested |
| any | Today leaves an 11 MB build folder behind at each stopped refresh (4ced5b96795f) | from the shelved 992; fills a user's disk |
| any | The File Browser scans the home folder and causes macOS popups (5a5ae34af9a0) | from the shelved 992; every Mac user sees it |
| any | Today on the phone: the login does not work (37f3d983db8d) | owner report 2026-12-27; find out which login first |

Stories 1 and 3 touch different modules and can run side by side. Two builders
at most.

A manager is restarted at the next finished story, once, when the first of
these is true: its session is about 60% full, its conversation was shortened
once, or it has run 24 hours. No study decides this first; each restart writes
one line with its trigger and result, and the limits are adjusted from those.

## After v1.0.0 (backlog, no sprint)

The same restart for the steward and the assistant (12d223997bae), re-planning
(3d0ab0a21857), restarts that learn (c01f58c2eaed), a test run never touches
the person's services (2fb1521ec247), and the Today judge from a fresh copy
(c6f61ac395d1). The separate measuring story (a4a0af3f3c81) is replaced by the line above. Until
2fb1521ec247 is done, the full internal/agentos tests run only on the gate host.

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
