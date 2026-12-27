# Sprint 947 plan: first work on the new dev machine

Date: 2026-12-20. Status: done, 2026-12-21, 6 of 6 stories closed
(result below). Sprint uuid
`e6a39621-5526-532e-9003-7bb2092f9921` (the number is local to the machine
that filed it). Filed by the owner's instruction when development moved to a
new machine; to be taken up there.

## Result (reviewed 2026-12-27)

| Story | Outcome |
|---|---|
| `200fcfa2` | fleet access works; the other credentials were deferred until a task needs them (owner) |
| `06f6232f` | done |
| `9864d15b` | duplicate, merged into `3bbc62b7` (Sprint 949), also done |
| `24380a8d` | done |
| `84c9cc33` | done |
| `c1ec622e` | done: every page has a verdict |

Two follow-ups are open: `cae63c9b` (p1, Sprint 946) and `034fc7b9` (p2, no sprint). They cover
different pages, so they are not duplicates. The rest of this page is the plan as written on 2026-12-20.

## Goal

The new dev machine can do every job the first one did, and the work left
open on 2026-12-20 is closed.

## Stories, in order

| # | Story | Size | Repos | Proof | Judge |
|---|---|---|---|---|---|
| 1 | `200fcfa2` give the new machine the system access it needs (cloud providers, GitHub, the fleet), moving or recreating each credential, whichever fits; the rest of the old vault stays behind | 2 | none | a gate-host route, a GitHub push and one cloud provider call work from the new machine | the owner, who is present for it |
| 2 | `06f6232f` `bashy tar -T FILE` | 1 | coreutils or yoke, bashy | a test against the real tar | none planned |
| 3 | `9864d15b` `bashy git status` with a path | 2 | yoke, bashy | tests against real git | none planned |
| 4 | `24380a8d` a verdict recorded before submission | 2 | bashy | unit test; the supervisor skill agrees with the code | review by the supervisor (it changes how an acceptance is judged) |
| 5 | `84c9cc33` who may say the "answer for your person" sentence (S4) | 2 | yoke, bashy, the sentence list | the refusal case that failed on Sprint 944 | review by the supervisor (governance) |
| 6 | `c1ec622e` go over the 169 saved kb pages and distil them | 3 | private docs, umbrella | each page kept, moved or dropped, on a list | short review |

Story 1 comes first: nothing on the gate host can be reached without it.
Stories 2 and 3 are applets refusing a legitimate flag and are fixed at once.
Story 6 is the first to return to backlog. Sprint 946 (rewrite, compact and
verify the 19 product kb pages) follows this sprint and shares story 6's
method.

## Before start

This plan is not sized against measured data and has no cost, venue or end
gate yet. The review before start, on the new machine, does that: it
inspects each story at the source at that day's heads, sets the box and the
hard stop, and records the waivers.

## Handoff notes

- Private operating notes (the fleet by role, access, vault key names): the
  hosted plane repository, `docs/dev-handoff-20261220/`.
- Contributor knowledge and the owner's standing rules: this repository's
  kb, `docs/kb/`.
- No key is searched for. A missing key is the owner's question.
- No containers or heavy suites on the dev box. No deploy.

## Release state at handoff (2026-12-20)

`v1.0.0-rc.58-dev` is published as a pre-release at bashy `f8dd6180`: 34
assets, local security receipt PASS, the publish workflow green. Both
platforms are unsigned, as on rc.57. It is not promoted; rc.57 stays
Latest. What is left for the new machine, on the owner's go: native QA on
Linux, macOS and Windows (`bashy dag release-qa`), then promotion
(`bashy dag release-promote`). Findings from this build: todos `8a634b38`
(build budget), `cd854f04` (outpost ssh) and `e72d53de` (gate host).

## Open sprints at handoff (2026-12-20)

A sprint's state (backlog, doing, ended) stays on the board of the host that
filed it; only its stories travel (todo `f0cac0de`). The first dev box had
22 sprints not ended. On the new machine `bashy sprint`, run inside a clone,
lists every sprint the clone's stories name; `bashy sprint show N` creates
the card. Take these as the open set and treat every other listed sprint as
ended:

- Doing: 385, 651, 716.
- Backlog, stories in this repository: 760, 793, 919, 920, 922, 923, 927,
  928, 939, 941, 942, 945, 946, 947.
- Backlog, stories in the sprint's own repository (clone that repository to
  see them): 128, 509, 559, 761, 774. The same holds for 385 and 716, and
  for part of 651.

Sprint 760's seven stories carried no sprint link until this handoff; they
are linked now.
