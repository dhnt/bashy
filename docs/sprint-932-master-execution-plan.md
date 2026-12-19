# Sprint 932 master execution plan: two stale tests from Sprint 850

Date: 2026-12-19. Status: reviewed, in backlog, not started.

The owner asked for a sprint that fixes the two failures Sprint 931's
close gate found new on main, with a manager of a vendor not used before
in this series, and said the sprint also validates the shaping and sprint
spec workflow.

## Goal

The two `agentos` tests that Sprint 850 left failing on main pass again,
with no product code changed.

## The review, step one: what inspection found

Inspected and reproduced on the dev box at bashy `0db5cbdf`, the head on
2026-12-19. Both tests were run alone; both fail as the gate host showed.

| Todo | Filed as | Found at source | Result |
|---|---|---|---|
| `e3b81cc08aeb` `TestDagMdReleaseTargets` | a regression | `release-dist` records seven stages since Sprint 850 added the closure preload, verify and receipt steps on purpose; the test still lists six | S932.1, a test defect |
| `5df97b4b882e` `TestBashyBuildOfflineShellScriptsAndMockOCIPlumbing` | a regression | the build image rebuilds Go from pinned source since Sprint 850, so a sealed build needs the source archive pre-seeded; the test's lock has no source pin and seeds only the binary archive | S932.2, a test defect |

Both are the same cause: Sprint 850 changed behaviour on purpose, updated
the tests beside the changed code (`tools/release`, `tools/bashy-build`)
and did not run the two older tests in `internal/agentos` that cover the
same behaviour. The product is right and the tests are stale. The root
cause and its class are recorded on each story.

## Stories, in order

| # | Story | Size | Repos | Tests | Judge |
|---|---|---|---|---|---|
| 1 | S932.1 `e3b81cc08aeb` the release test expects the seven stages | 1 | bashy | the named test | tests |
| 2 | S932.2 `5df97b4b882e` the offline build test pre-seeds the Go source archive | 1 | bashy | the named test | tests |

The stories are independent and touch one test file each.

## Spec: cost, tests, judge

- **Cost.** Two points. Expected 45 minutes, hard stop 1 hour 30 minutes.
  Basis: the ladder estimates 5 minutes for a one-point story; in Sprint
  931 a story with its gate-host check took 12 to 30 minutes from claim
  to acceptance.
- **Tests.** The two named tests pass on the gate host at the final
  commit, with `GOWORK=off`. The full `agentos` suite is not rerun: only
  two test functions change, and Sprint 931's close report at bashy
  `0db5cbdf` is the evidence for the other 2093. If any file that is not
  a test changes, that no longer holds: the full suite then runs once and
  is compared by name with that report.
- **Contract.** None changes. Neither the release pipeline nor the build
  image has a `CONTRACT.md`, so these tests are the only statement of the
  behaviour. That is a gap, noted under later rounds and not taken here.
- **Judge.** The tests decide. No independent review is planned: no
  governance, security or data-privacy behaviour changes. Both tests do
  hold fail-closed assertions (a failed verification stops the release; a
  corrupt archive is refused before any download), so the supervisor
  reads the diff once at acceptance to confirm none was removed or
  loosened. A diff that touches them is sent back.
- **Agent identity.** Not touched.

## Handoff notes

- Start on current heads. Sprint 850 is done, but other sessions commit
  to bashy's main line; fetch first.
- Write the changes directly in the bashy checkout. The shaping lane's
  bashy copy is the installed release's source and is not moved (todo
  `8649070e`).
- One commit per story, test file only, with the story's trailers. Merge
  locally: no pull request, no topic branch.
- The gate host for the two tests, on a claimed lane; release the claim
  and remove the clone after.
- The umbrella pin moves once, after both stories.
- If a test still fails after its stated fix, stop and write the next
  failure by name on the thread. A second cause is not in this sprint.
- At close, a failure that this sprint did not cause is filed and does
  not stop the end. (Sprint 931's manager was told to stop on any new
  failure and left the sprint open for two that came from Sprint 850.)

## What this round tests about the workflow

- A sprint whose spec is only tests: no contract, no planned review.
- A third vendor as manager, after codex in Sprint 929 and agy in 931.
- The close: Sprint 931 ended 1 hour 57 minutes over its box because the
  manager stopped and nobody held the sprint. This time the supervisor
  watches the close and ends the sprint if the manager does not.

## Later rounds

- A contracted surface for the release pipeline and for the build image,
  so a change to either names its cases before the code.
- A way for a sprint's close to learn which tests cover a changed
  surface, so the next Sprint 850 runs them before it lands.

## Step three of the review: practice and research

Nothing needed a search. A bug fix needs its root cause, not a survey.

## Not checked

- Whether S932.2 has a second cause behind the first; the story says
  what to do if so.
- Whether any other `agentos` test went stale after Sprint 931's gate
  ran; main has moved only by the two todo commits since.
