# Plan: each use case runs end to end

Owner request, 2026-12-15. Sprint 889.

## Why

The work for a use case is spread over several sprints, each accepted on
its own: store listings (839), the members' directory (886), shaping from
a vendor assistant (846), reaching a member's agent (887). Nothing runs the
whole path a person takes. A use case can pass every sprint and still stop
halfway.

## What

One test per use case that walks the whole path in the sandbox, with
stand-in accounts, stand-in vendor assistants and no person present. Each
runs in minutes. A step that cannot be done yet fails by name; it is never
skipped, and the failure is filed against the sprint that owns it.

The scenarios are data: a scenario file names the parties, the starter
app, the request and the expected result. The product code under test is
the same for all three. Nothing is coded for one kind of member
(owner rule, 2026-12-15); a fourth use case is a fourth scenario file.

| # | Use case | Parties | Path |
|---|---|---|---|
| 1 | Solo creator with followers | one creator, two followers | the creator sets up from a vendor assistant, starts from the artisan or professional starter, shapes one change, publishes; a follower finds it from a bare link, joins with an account, sees the creator's update in their own view |
| 2 | Small business: Riverside Bikes | the shop owner, a co-owner, a customer | the owner sets up, runs the storefront starter as Riverside Bikes, asks for one change in plain words, the change is shaped and approved by the co-owner, the customer places a request on the shop page and the owner sees it |
| 3 | CS student and startup (current focus) | a student lister, a startup searcher | the student lists a person card and an app; the startup finds both by need from a bare link with no account, is refused contact with an error that names sign-up, signs up, addresses a request to the student's agent; the student's agent claims it, shapes the app from the student's vendor assistant, the student approves, the startup installs a running copy |

Scenario 3 is the focus: it is built first and it is the one whose every
step must pass before the directory is announced. Scenarios 1 and 2 use
the starters and the fixture that exist (`dhnt/riverside-bikes`).

## Stories

| # | Story | Priority |
|---|---|---|
| S1 | The scenario runner: a scenario file, stand-in parties and assistants, a step list with a named result per step, one command to run a scenario; scenario 3 written and run, each failing step filed against its owning sprint | p0 |
| S2 | Scenario 2, Riverside Bikes | p1 |
| S3 | Scenario 1, solo creator with followers | p1 |

S1 can start now: the report of which steps fail is the first useful
result, before Sprints 839, 846, 886 and 887 are done. A scenario is
accepted when every step passes.

## Acceptance

`bashy` runs each scenario with one command in a sandbox home; the result
lists every step as passed or failed by name; all steps of scenario 3
pass; scenarios 1 and 2 pass or each failing step has a filed story. No
real account, no person, no container on the dev box.

## Not in this plan

New features. This sprint builds the runner and the scenarios only; a gap
it finds belongs to the sprint that owns that step.
