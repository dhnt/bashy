# Sprint 943 master execution plan: a framework agent holds a deputy seat; one kb page

Date: 2026-12-19. Status: reviewed, in backlog, not started, no manager
named.

The owner asked for a new sprint from the two stories Sprint 937 returned,
after a re-review.

## Goal

A CrewAI agent registered by the one skill-script holds a short deputy
grant and makes one attributed, scoped act, and an agent given only the kb
page gets there in minutes.

It serves requirement `852d9374d065` (use any agent framework from bashy;
a rod, not a fish), goals g2 and g3. Goal g1 was delivered by Sprint 937.

## Why the stories came back

Sprint 937 delivered one of three stories in 3 hours 29 minutes of a
4-hour box. The first story took 3 hours 5 minutes: about an hour on the
test venue (a container runner that failed on the gate host, a lapsed
lane, the wrong image, a route that needed a login) and about an hour
building and then cutting an installer, a launcher and a container that
the design never asked for. The other two stories were not started.

## The re-review, step one: what inspection found

Inspected at yoke `92169e05` and bashy `5562dbf8`.

| Story as returned | Found at source | Result |
|---|---|---|
| S937.2: new assertions for a time-limited deputy, and the contract check run against a supported CLI and CrewAI | yoke `pkg/steward/deputy_test.go` already proves in-scope acts, cross-scope refusal, stale epoch, expiry, revoke, self-judging and unknown labels. The chain-of-command contract has 68 assertions and none mentions a deputy | cut from 5 points to 2: the contract cites the tests that exist, plus one case for a framework occupant |
| the same | a deputy grant names an instance, and a launched agent gets its instance at launch; whether the crew's act carries the crew's identity is not known | its own one-point probe, first |
| S937.3: one kb page and two timed trials, in a gate sandbox | the example is now one skill-script on plain bashy; setup measured 35 to 59 seconds | cut to the page and one trial, 2 points; no container |
| the second framework trial | part of the requirement's goal, independent of the page shipping | split out, 2 points, first to return |

## The owner's three rules, applied

- **Inspect bashy first, do not repeat it.** The deputy cases are cited
  from existing tests, not rewritten.
- **Bashy is all you need.** Python comes from `bashy uv`; a gap is filed
  or fixed in bashy, never routed around.
- **KISS and MVP.** One skill-script and a recipe is the delivery. No
  image, no installer, no launcher. The proof is plain bashy from a clean
  bashy home on a claimed gate-host lane.

## Stories, in order

| # | Story | Size | Repos | Proof | Judge |
|---|---|---|---|---|---|
| 1 | S943.1 `d11325a7` probe: can the CrewAI agent hold a deputy grant and make one attributed, scoped act | 1 | none | the commands and journal lines, or the failing case filed | none: it is a finding |
| 2 | S937.2 `a048c567` the chain-of-command contract states the deputy seat and cites the tests that prove it | 2 | bashy | the contract check on the gate host | review by the supervisor |
| 3 | S937.3 `c80b25f4` one kb page and one timed page-only trial | 2 | bashy | the trial's transcript and an empty product diff | short review by the supervisor |
| 4 | S943.4 `120ed533` a second framework by the page alone | 2 | bashy (the page only) | the recorded run | none planned |

Story 1 decides the shape of story 2: if the probe works, its run becomes
one assertion; if not, the case goes under "Not yet asserted" with its
todo. Story 4 is the first to return to backlog, then story 3.

## Spec: cost, tests, judge

- **Cost.** Seven points. Expected 1 hour 30 minutes of story work and 40
  minutes of close; hard stop 4 hours. Basis: the ladder gives 5, 8, 8 and
  8 minutes; measured story work on Sprints 931 to 937 ran three to
  fifteen times the ladder, and this sprint has one contract check on the
  gate host.
- **Venue, checked.** Sprint 937 showed on the gate host that plain bashy
  as a non-root user installs Python 3.13 and CrewAI 1.15.54 with `bashy
  uv`, and that the example's proof passes offline with a local fake
  model. Nothing else is needed.
- **End gate, checked.** `GOWORK=off go build ./... && GOWORK=off go vet
  ./internal/agentos` in bashy. The examples catalog test is red at the
  starting revision (todo `46c9a921`) and is not part of the gate.
- **Judge.** Story 2 states who may act with a steward's delegated
  authority, and story 3 tells an agent how to grant it; both are
  reviewed. Stories 1 and 4 are accepted on their recorded runs, with the
  waivers recorded before handoff.

## Handoff notes

- The brief carries the three rules and the shape as a limit: nothing is
  built around the skill-script.
- The manager claims each story when it starts it, and keeps its gate
  lane claim alive.
- No model key and no real account in any run.
- Merge locally. Only bashy is expected to change; if yoke changes, it is
  pushed before the bashy pin.
- No containers or heavy suites on the dev box. No deploy.

## Not checked

- Whether a steward act can be offered to the crew as one of its
  restricted tools; story 1 answers it.
- Pydantic AI's current pin and licence; story 4 checks at the source.
