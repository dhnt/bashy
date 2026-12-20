# Sprint 936 master execution plan: concurrent work in the same repositories

Date: 2026-12-19. Status: reviewed, in backlog, not started, no manager
named.

The owner asked whether bashy should better support several agents and
sprints working in the same repositories and submodules at once, with
guidelines and built-in commands, and approved a sprint after inspection.

## Goal

Two sprints can run in the same repositories at once without one seeing
or sweeping the other's unfinished work, and the supervisor sees the
overlap before handoff.

## What happened on 2026-12-19

Sprints 934 and 935 and one ad hoc run worked in yoke at the same time.

- Sprint 934's manager edited yoke `pkg/weave` in the shared checkout
  with nothing committed for a while.
- Sprint 935's manager worked in its own clones only because the brief
  said so; the supervisor had found the overlap by hand.
- Both sprints bump the bashy and umbrella pins; a hand-written note was
  the only ordering.
- The ad hoc run stayed in its workspace and was still reported as an
  isolation violation when Sprint 934 committed in the shared checkout.

## The review, step one: what inspection found

Rechecked at yoke `798268aa` and bashy `c651c4f6`.

| Need | Found at source | Result |
|---|---|---|
| An isolated place to work | a dispatched worker gets a full local clone (`pkg/weave/weave_impl.go`); `sprint end` reclaims what the sprint owns. A manager handed a sprint gets none | S936.1, for the manager only |
| Git worktrees | considered and decided against in the code: a worktree shares objects and refs with the checkout | not built; the reason goes in the kb page |
| Seeing who else is there | `sprint prune` prints a SHARED line per repo; on Sprint 935 it listed sixteen sprints, fifteen with no live manager, and no file or run | S936.2, narrowed to what is live |
| Ordering pin bumps | `bashy claim` holds a path set and was built after one session swept another's staged pins; `mod sync` plans edits and writes the consumer without a hold | S936.3 |
| Detecting a run that wrote outside its workspace | a coarse detector by design (`weave_isolation.go`): any change in the live checkout counts | held, todo `d5ad96de`: one sighting |
| Guidance | no shipped kb page on working beside other agents; the rules are in the project instructions and in agents' own notes | S936.4 |
| Work across hosts (loom, outpost) | every collision seen was on one host | held for a later round |

## Prior art

- **Inside bashy:** weave workspaces, the isolation detector, `bashy
  claim`, `sprint prune`, `mod drift` and `mod sync`.
- **Outside:** the common practice for parallel coding agents is one git
  worktree per agent, chosen for disk and speed, with merges serialized
  behind tests. Sources that cover submodules advise full clones instead,
  at the cost of disk. Git's own index and config locks make two agents
  in one working folder fail.
- **Pitfalls:** shared refs and config across worktrees; an agent that
  leaves its folder; isolation that hides, and so delays, integration
  conflicts.
- **Taken:** a workspace per agent and serialized integration (the pin
  claim). **Not taken:** worktrees, for the reason already in the code
  and because this project is submodules throughout; a merge queue, which
  needs a forge.

## Stories, in order

| # | Story | Size | Repos | Tests | Judge |
|---|---|---|---|---|---|
| 1 | S936.2 `7129f491` one report of who else is working where this sprint will work, shown at handoff | 2 | yoke | unit | tests |
| 2 | S936.1 `5607365d` a manager that does story work gets an isolated workspace for the sprint | 3 | yoke, bashy | unit | tests, and a short review by another vendor |
| 3 | S936.3 `26bd6744` a pin bump through `mod sync` takes a claim | 2 | yoke or bashy | unit | tests |
| 4 | S936.4 `b1805c7c` one shipped kb page | 1 | bashy | the kb search in its acceptance | none planned |

The report goes first: it is read-only and the workspace story's
acceptance uses it. The kb page is last because it names the verbs the
others deliver. Story 3 is the first to return to backlog.

## Spec: cost, tests, judge

- **Cost.** Eight points. Expected 1 hour 30 minutes of story work and 40
  minutes of close; hard stop 4 hours. Basis: the ladder gives 8, 12, 8
  and 5 minutes of coding; measured story work on Sprints 931 to 933 ran
  three to nine times the ladder.
- **Tests.** Unit per story. yoke `pkg/weave` once at close on the gate
  host. Known failures on the dev box that are not a target:
  `TestSprintBandHandoffPTY` (todo `96d8f010`) and six `TestSprintDrive*`
  (todo `e1707bb9`).
- **Judge.** Tests decide. S936.1 changes where a manager works, so it
  gets one short review by another vendor. The other three are waived
  before handoff.
- **Contract.** If a surface with a `CONTRACT.md` states where a manager
  works or what a handoff prints, that contract changes first.

## Handoff notes

- Run it after Sprints 934 and 935 have closed, or in a weave workspace;
  it changes `pkg/weave`, where both are working.
- Each new refusal names the holder, the cause and the next command.
- Merge locally. yoke is pushed before the bashy pin; a bashy pin bump
  also moves the nested `bashy/yoke/go.mod`, `go.sum` and the record in
  `internal/agentos/src_mount.go`.
- No containers or heavy suites on the dev box. No deploy.

## Later rounds

- The isolation warning names what changed and whose it is (`d5ad96de`).
- Workspaces and claims across hosts through loom and the outpost.
- A fence, not only a detector, around a run's workspace.

## Preflight and limits

The pool passes the caller’s directory to its manager. Keep that launch
path. Give the manager an on-demand clone command and name it at handoff.
Use the existing workspace machinery. End must preserve uncertain work.
The numbered cases on the four stories are the acceptance checklist.

Sprint 938 (`d7d5d296`) already connects a resource claim with
`--story` to the eligible assignee or manager in a running sprint.
Keep that hook and the existing explicit claim path. A resource hold
does not confer authority to take another agent’s story. The overlap
report reads state without claiming anything. Manual pin checks are
tracked separately in `029ff213`.

The estimate includes serialized integration and independent review
of S936.1 before push. Recent comparable sprints took 45 minutes (943)
and 118 minutes (938). Use separate clones, claim before integration,
rebase before each push and submit one story at a time. Test the full
weave package with `GOWORK=off GOMAXPROCS=6 go test -count=1 -timeout=20m ./pkg/weave`
on a claimed gate lane. Compare failures by name with the starting
revision on the same lane. See the sprint thread for the baseline.
