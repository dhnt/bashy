# Sprint 933 master execution plan: supervision from an interactive session

Date: 2026-12-19. Status: reviewed, in backlog, not started. Handoff
waits for the owner.

The owner asked for a sprint from the supervision findings of Sprints 931
and 932 (todo `98feb7a7`) and for its review, after a retro of the three
supervised rounds. The owner also asked whether the supervisor should
stand directly above the sprint manager in the chain of command, and
left the call to the supervisor.

## Goal

A supervisor working from an interactive session is recorded as itself,
is the manager's direct superior for the sprint, and the scorecard
credits the manager that delivered.

## The retro behind this sprint

| Sprint | Manager | Size | Story work | Close | What review added |
|---|---|---|---|---|---|
| 929 | codex | 10 points, 6 stories | about 30 min | about 50 min | one regression, caught only by the close gate |
| 931 | agy | 10 points, 4 stories | 82 min | 38 min gate, then open 1h57m | two defects, both on the two stories planned for review |
| 932 | muse | 2 points, 2 stories | 16 min | 14 min | nothing; the tests were enough |

- Review found defects where it was planned and added nothing where it
  was skipped. The review rule stands.
- A manager follows an instruction as written. One stopped on "a failure
  that is new" and left its sprint open; one opened a 2-hour box and
  ended with no gate because the terms were prose in a brief.
- The close costs more than a small story.
- Reproducing a bug before writing its story turned two reported
  regressions into two one-file test fixes in five minutes.

Five rules from this went into the shipped supervisor skill on
2026-12-19 (bashy `ef58c954`), with one paragraph on the chain. They
need no code.

## The review, step one: what inspection found

Inspected at yoke `86d6dedb` and bashy `ef58c954`. Whoever dispatches
inspects again if either has moved.

| Finding in `98feb7a7` | Found at source | Result |
|---|---|---|
| 1 the holder's own `handoff` and `end` logged as a bypass | the saved token is read only when the caller's identity equals the holder; an interactive session has none; the notice names no fix | S933.1 |
| 3 the supervisor's comment recorded under the manager's name | a thread entry is authored by the sprint's owner or lease holder before the caller's own identity | S933.1, the same area |
| 2 scorecard credited to the reviewer | the delivery manager is found only through a "handoff to REVIEWER" entry; a take-back leaves none | S933.2 |
| 4 the box was not carried | built at head (`sprint supervise --max`), not in the installed release | no story; check after the release |
| 5 acceptance refused, then overridden | the refusal already names the waiver command; the supervisor had not recorded the waiver | skill rule, done |
| 6 the sprint ended with no gate | the plan records a test level, not a command | skill rule, done |
| the owner's question on the chain | a conductor's parent is the steward or a steward's deputy covering the sprint; only the steward grants a deputy; a named reviewer is not in the chain | S933.3 |

## Stories, in order

| # | Story | Size | Repos | Tests | Judge |
|---|---|---|---|---|---|
| 1 | S933.1 `21ed96c0` a thread entry is authored by its caller; a bypass notice names the fix | 2 | yoke, bashy | unit, then the contract's check | independent review |
| 2 | S933.2 `ae0e653d` the scorecard credits the manager that delivered | 1 | yoke, bashy | unit, then the contract's check | independent review |
| 3 | S933.3 `79b45832` the supervisor is the manager's direct superior for the sprint | 2 | yoke, bashy | unit, then the contract's check | independent review |

Story 1 first: it is the one that misattributes authority today. Story 3
is the only feature, is last, and is the first to return to backlog. It
has a size limit written on it: past about 100 lines it stops and gets
its own plan.

On the owner's question: yes, with three limits that keep it from
costing more than it gives. The manager stays free in how it works and
consults only on what would change the reviewed terms or would otherwise
go to a person. The link lasts for the sprint only. The supervisor gains
no decision it could not make before; a person-only decision passes
through.

## Spec: cost, tests, judge

- **Cost.** Five points. Expected 1 hour of story work and 40 minutes of
  close; hard stop 3 hours. Basis: Sprint 931 took 82 minutes for ten
  points with two review rounds, and 38 minutes for its close gate.
- **Contract.** All three change the chain-of-command surface. Each
  changes `bashy/shapeware/chain-of-command/CONTRACT.md` first, one
  assertion per case, the cases that must keep working included.
- **Tests.** Unit tests per story. The chain-of-command contract's check
  on the gate host after each story. At close: that check, the
  agent-identity contract's check (story 1 changes who is recorded as
  saying what), and the yoke `weave` and `team` packages with bashy
  `agentos`, compared by name with Sprint 931's close report; the 28
  known `agentos` failures are the baseline.
- **End gate.** `GOWORK=off go build ./... && GOWORK=off go vet ./internal/agentos`
  in the bashy checkout, as for Sprint 931.
- **Judge.** Every story changes who is recorded as holding authority,
  so each gets an independent review by the supervisor, of another
  vendor than the manager. No waiver is recorded.

## Handoff notes

- The supervisor is your direct superior for this sprint. Bring anything
  that would change scope, acceptance, budget, tests or judge to it on
  the sprint thread before acting.
- Start on current heads; yoke pushed before the bashy pin. A bashy pin
  bump also moves the nested `bashy/yoke/go.mod`, the record in
  `internal/agentos/src_mount.go`, and `go.sum` (Sprint 931 missed the
  last).
- Use the shaping lane for the yoke halves; write the bashy halves
  directly (todo `8649070e`).
- Merge locally: no pull request, no topic branch.
- Submit each story and wait for the review verdict before accepting it.
- A failure this sprint did not cause is filed and does not stop the end.
- No containers or heavy suites on the dev box. No deploy.

## Later rounds

- An interactive session with an identity of its own.
- The reviewed terms carried as values by the handoff, once the Sprint
  929 flags are released.
- The copy a wish builds on (`8649070e`) and a wish across repositories
  (`af103279`), still the two blockers of the shaping lane for bashy's
  own source.

## Step three of the review: practice and research

Nothing needed a search. Story 3 applies the deputy rule bashy already
has; the prior-art note is on the story.

## Not checked

- Whether a manager's `approve request` can be delivered to a supervisor
  that is an interactive session; story 3's worker confirms, and says so
  on the thread if it cannot.
- Whether setting an agent name in the interactive session's environment
  already avoids the bypass notice; story 1's worker confirms.
