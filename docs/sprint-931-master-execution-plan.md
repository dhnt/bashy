# Sprint 931 master execution plan: shaping lane, round one

Date: 2026-12-18. Status: reviewed, in backlog, not started.

The owner asked for a sprint from the shaping-lane todos and for its
review, and said this is one round of several toward a shaping lane that
can carry bashy's own changes. The todos came from running both stories of
Sprint 930 through the lane.

## Goal

A change to bashy's own source can be proposed, sent back, approved and
undone in the shaping lane, and each of those is stated in the shape
contract.

## The review, step one: what inspection found

Inspected at yoke `a51845c6` and bashy `6599f085`, the heads of both on
2026-12-18. Whoever dispatches inspects again if either has moved.

| Todo | Found at source | Result |
|---|---|---|
| `34f85694` the shape contract and source proposals | the contract has S-01 to S-32 for shaped apps and one paragraph on source proposals marked not yet asserted; its launcher is a one-line shim and cannot cite a Go test, where the two other surfaces can | S931.1 |
| `c70337ad` no undo after approval | `shape undo src/REPO` closes the newest open proposal and otherwise errors; a merge records the base and merged commits on the proposal; `src revert` resets the whole local branch | S931.2 |
| `e26dd049` the copy cannot move forward | the upgrade **already** skips a local commit the new base carries, but only when each touched file is identical; it failed because upstream changed the same lines again | S931.3, narrowed |
| `cb9d1b87` no rework | a wish always clones the local branch and opens a new proposal; nothing updates an open proposal's head | S931.4 |
| `af103279` a change that spans repositories | the spec's section 4.3c is proposed and unimplemented; the local module proxy can serve an unpublished commit | held: a mass change, needs its own plan |
| `8649070e` one checkout, two purposes | the installed bashy reads adapter scripts from the managed bashy checkout a wish builds on | held: needs a design first |

One todo was wrong as filed. `e26dd049` asked for the upgrade to recognise
a local commit already upstream. It does. The todo was written from the
failure without reading `upgrade.go`, and is corrected.

## Stories, in order

| # | Story | Size | Repos | Tests | Judge |
|---|---|---|---|---|---|
| 1 | S931.1 `34f85694` the shape contract asserts source proposals, citing Go tests | 2 | bashy | the contract's own check | none planned |
| 2 | S931.2 `c70337ad` undo the last approved source proposal | 3 | yoke, bashy | unit, then the contract's check | independent review |
| 3 | S931.3 `e26dd049` `src upgrade` moves past a local commit that upstream carries and then changed | 2 | yoke | unit | independent review |
| 4 | S931.4 `cb9d1b87` send a source proposal back for rework | 3 | yoke, bashy | unit, then the contract's check | none planned |

Story 1 goes first: stories 2 and 4 change the shape surface, and by the
project's rule each changes the contract before the code. Story 3 is
independent. Story 4 is the first to return to backlog if the budget runs
short.

## Spec: cost, tests, judge

- **Cost.** Ten points. Expected 1 hour 30 minutes, hard stop 3 hours.
  Basis: the ladder estimates 8, 12, 8 and 12 minutes for these sizes, 40
  minutes in all, and Sprint 929's close took about 50 minutes. Each
  contract check on the gate host took 5 to 15 minutes on 2026-12-18.
- **Tests.** Unit tests per story. The shape contract's check on the gate
  host after each story that changes the contract. The full gate once at
  close, every failure compared by name with the pre-sprint commits; the
  28 known `agentos` failures, the one in yoke `shape` and the two in yoke
  `meet` are the baseline, not a target.
- **Judge.** Decided per story, by the owner's rule of 2026-12-18: tests
  and assertions first; an independent review where they cannot cover the
  case.
  - Stories 2 and 3 get an independent review by an agent of another
    vendor. Story 2 reverses an approval and writes to the checkout the
    installed bashy runs from. Story 3 decides which approved local work
    is dropped. Both are shared state, and a wrong result is not seen at
    once.
  - Stories 1 and 4 are accepted on their tests and assertions.
- **Agent identity.** If a change lands in
  `bashy/internal/agentos/agentos.go`, `yoke/pkg/bus` or
  `yoke/pkg/principal`, the agent-identity contract's check runs at close.
  None is expected.

## Handoff notes

- **Scheduling a reviewer can fail on this host.** The instance records of
  several agent families are over their cap, and `sprint review` then
  refuses with "cannot verify review launch" (todo `1872c2f9`). Check
  `bashy instance open FAMILY` first; raise `BASHY_INSTANCE_CAP` for that
  one call if the family is over its cap.
- **Use the lane for the yoke halves, with its fixes.** A candidate bashy
  built at head, run by its full path with `BASHY_ADAPTERS_ROOT` set to
  the bashy checkout, has `shape wish src/yoke --test CMD`. Move the
  lane's yoke copy to the head first with `bashy src upgrade yoke COMMIT`.
- **Write the bashy halves directly.** The lane's bashy copy is the
  installed release's source (todo `8649070e`); do not move it.
- **Merge locally.** No pull request and no topic branch for work done on
  the owner's machines; a lane-approved commit is applied onto the main
  line.
- **Pins by hand.** A bashy pin bump also moves the nested
  `bashy/yoke/go.mod` and the record in `internal/agentos/src_mount.go`.
- **Investigate after the first failure.** No retry before the cause is
  known.
- Contract first, then failing tests, then code. No containers or heavy
  suites on the dev box. No deploy.

## Later rounds

- A wish with ordered parts across repositories and one undo
  (`af103279`), which depends on story 2.
- The copy a wish builds on is not the copy the installed release runs
  from (`8649070e`).
- Redo after undo; rework by another agent; a contracted surface for
  `bashy src`.

## Step three of the review: practice and research

Nothing needed a fresh search. Undo as a new commit on top (never a
rewrite of history), and recognising an already-applied change by
comparing diffs, are how git's own `revert` and `cherry` work.

## Not checked

- How the shape surface's build can take the shared launcher without
  changing what S-01 to S-32 run; story 1's worker confirms.
- Whether a merge of a proposal is always a fast-forward, which decides
  how story 2 finds the state to return to.
