# Sprint 935 master execution plan: supervision credit and chain, GLM-5.4 for zcode

Date: 2026-12-19. Status: reviewed, handed to a muse manager.

The owner asked for a sprint from what Sprint 933 left, and for a story
that updates the zcode models for GLM-5.4.

## Goal

The scorecard credits the manager that delivered, the supervisor is the
manager's direct superior for the sprint, and zcode can run GLM-5.4.

## Where the stories come from

Sprint 933 closed with one of three stories. Its zcode manager took 1 hour
47 minutes on the first story and did not start the second in 39 minutes,
so the supervisor ended the sprint and returned two stories to backlog.
Both were inspected and reviewed for Sprint 933
(`sprint-933-master-execution-plan.md`); neither has changed, and yoke's
`pkg/weave` moved only by Sprint 933's own story. Whoever dispatches
inspects again if `pkg/weave/sprint_ladder_scorecard.go` or
`pkg/team/chain.go` has moved.

The GLM-5.4 story is new. Inspected at yoke `7902704d`:

| Found | Where |
|---|---|
| `glm-5.3` is the newest full-size GLM record: band 4, key ref `zai`, the coding-plan endpoint, 1M context | `pkg/fleet/baseline/models/glm-5.3.yaml` |
| `zcode-glm-5.3` holds the alias `glm`; there are also ycode and opencode agents and a flash variant | `pkg/fleet/baseline/agents/` |
| one price row per GLM model | `pkg/llmprice/table.go` |
| `glm-5.2` is retired with `replaced_by: glm-5.3` | `pkg/fleet/baseline/models/glm-5.2.yaml` |

From outside, on 2026-12-19, secondary sources only: the id is `glm-5.4`,
released 2026-11-23 to GLM Coding Plan seats; the standalone API is said
to open later; the context length is reported as 1M by some and as
unpublished by others. No vendor model card was found. The story therefore
starts with a check at the endpoint.

## Stories, in order

| # | Story | Size | Repos | Tests | Judge |
|---|---|---|---|---|---|
| 1 | S933.2 `ae0e653d` the scorecard credits the manager that delivered | 1 | yoke, bashy | unit, then the chain-of-command contract check | review by the supervisor |
| 2 | S935.3 `111cb488` zcode runs GLM-5.4 | 2 | yoke, bashy (pin) | catalog unit tests, `bashy model verify glm-5.4`, one live launch | tests and the live launch; no review |
| 3 | S933.3 `79b45832` the supervisor is the manager's direct superior | 2 | yoke, bashy | unit, then the contract check | review by the supervisor |

S933.3 is last and the first to return to backlog. It stops for its own
plan if its smallest change passes about 100 lines. S935.3 stops, with the
finding recorded, if the endpoint does not serve `glm-5.4` to this seat.

## Spec: cost, tests, judge

- **Cost.** Five points. Expected 1 hour of story work and 40 minutes of
  close; hard stop 3 hours. Basis: the ladder gives 5, 8 and 8 minutes of
  coding; each contract check on the gate host adds 12 to 30 minutes.
- **Tests.** As in the table. At close, yoke `pkg/weave`, `pkg/team` and
  `pkg/fleet` once on the gate host. Known failures on the dev box that
  are not a target: `TestSprintBandHandoffPTY` (todo `96d8f010`) and six
  `TestSprintDrive*` (todo `e1707bb9`).
- **Judge.** Two stories change who is recorded as holding authority, so
  each is reviewed by the supervisor, of another vendor than the manager.
  The model story is waived before handoff
  (`bashy sprint directive add 935 "REASON" --by operator --preapprove no-review:111cb488`).
- **Agent identity.** No change is expected in `pkg/bus`, `pkg/principal`
  or the front door. If one lands there, that contract's check runs at
  close.

## Handoff notes

- The supervisor sets its agent name in the environment before `take` and
  `end`; with that, Sprint 933 logged no bypass.
- Contract first on the chain-of-command surface, then failing tests, then
  code. Merge locally. yoke is pushed before the bashy pin; a bashy pin
  bump also moves the nested `bashy/yoke/go.mod`, `go.sum` and the record
  in `internal/agentos/src_mount.go`.
- A failure the sprint did not cause is filed with no sprint and does not
  stop the end. No containers or heavy suites on the dev box. No deploy.

## Triage at dispatch

Checked again before handoff, 2026-12-19. Heads have not moved (yoke
`7902704d`), and nothing new touched the scorecard or the chain.

- **Another sprint is working in the same package.** Sprint 934 is live
  and has uncommitted changes in yoke `pkg/weave` and bashy `examples` in
  the shared checkout, and holds gate lane 2. So the manager works in its
  own fresh clones of yoke and bashy, never in the shared checkout, rebases
  onto origin before each push, and claims a lane other than 2.
- **Order kept.** S933.2 first (smallest, same file family as Sprint
  933's story), the model story second, S933.3 last.
- **Manager.** muse, by the owner. On Sprint 932 it was the fastest and
  was loose on terms, so the brief gives the box, the hard stop, the end
  gate and the waiver as values.
- **Waiver recorded** for the model story before handoff.

## Not checked

- Whether the coding-plan endpoint serves `glm-5.4` to the seat on this
  host, and the model's context length; the first step of S935.3.
- Whether zcode's pinned source needs a newer revision to accept the new
  model id.
