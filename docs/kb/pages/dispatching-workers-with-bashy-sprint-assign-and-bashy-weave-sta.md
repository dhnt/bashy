---
id: 01a2933c-682e-720b-9a6b-a560538f31eb
seq: 84
form: page
type: runbook
title: 'Dispatching workers with `bashy sprint assign` and `bashy weave start`: form, probes, caps'
description: 'Gives the required form of `sprint assign`, the fresh-probe rule, the run-time cap by story points, the trailer block a weave run body needs, and what a worker''s workspace contains (local HEAD, no origin, no ssh key). WHEN an assign is refused ("no fresh exact-binding probe", "double-book", "resolves to 2 stores", "not an eligible fleet binding"), a worker hangs or dies at launch, a worker misses a ruling, or a run must be restarted or resumed (keywords: sprint assign, --repo, --band, --verify, weave fleet --probe, weave start --run, --resume, --max-runtime, points, weave say, directive, untrack, worktree)'
tags:
    - sprint
    - weave
    - dispatch
    - workers
    - fleet
    - probes
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:39Z"
---

# Dispatching workers: `sprint assign` and `weave start`

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## The required form

```
bashy weave fleet --fleet NAME --probe
bashy sprint assign N STORY --repo "$PWD" --band 3|4|5 --points P --agent NAME --verify "CMD" </dev/null
```

- `--repo`, `--band` and `--verify CMD` are required. Without `--verify` the worker's
  submit is refused.
- Assign refuses with "no fresh exact-binding probe in this venue" unless the probe ran
  from the `--repo` directory moments before. Probes are per venue and go stale within
  minutes for some agents, 1 hour at most.
- Probing several agents together leaves only the last one fresh (todo 41996b20). Probe
  and assign in the same call, one agent per call.
- `--repo` is the checkout that holds the story file: the superproject for its stories, a
  module's checkout for that module's stories.
- Carry the seat and lease (`BASHY_AGENT`, `BASHY_SPRINT_LEASE_TOKEN`) or the call is
  logged "detected bypass". `sprint assign` has no working `--dry-run`, and no `--base`
  (only `weave start --base` has one).

## Run it attached, in the background, stdin closed

- `sprint assign` and `weave start` stay attached to the worker until the run ends. Run
  one assign per background call.
- Never wrap them in `timeout`. It is a bashy builtin; the deadline kills the worker (exit
  -1), and killing the loop shell kills other runs' wrappers.
- Close stdin (`</dev/null`). A codex worker hung 80 minutes at "Reading additional input
  from stdin".
- Confirm the run is still `working` about 30 s after dispatch. Some workers were killed
  17 to 21 s in. For codex, a fresh rollout file in its sessions directory proves it
  started.

## Run time follows story points

- The cap by points: 1 = 20 m, 2 = 32 m, 3 = 48 m, 5 = 80 m, 8 = 2 h. Points are on the
  ladder 1, 2, 3, 5, 8; a point is 5 to 30 minutes of work.
- A larger `--max-runtime` is rejected after the run exists. Size the points for the
  slowest worker you might use.
- Weave verify had a hard 10-minute timeout (recorded 2026-11). A longer gate may need a
  conductor merge with recorded gate evidence.

## Refusals and what they mean

- "double-book": the agent is busy. Pick another binding of the same vendor.
- "not an eligible fleet binding": assign checks the fleet binding, not only the probe.
  An agent can probe usable and still be refused.
- `sprint assign --agent <clone>` dispatches as the parent agent (todo d769d6a5).
- `sprint assign --agent X` can record a different holder name. Read the assignee on the
  story before `sprint submit --as`.
- A backlog sprint refuses. `weave start` also refuses while the sprint is backlog, or
  when the body's Story-ID is owned by another agent.
- One worker holds a story. Split a cross-repo story into one story per repository
  (`todo add --sprint N`, `sprint goal add --id G1b --story ...`).
- Story or todo ids in a weave issue body trigger sprint claim rules: one claimant per
  story, and a `Story:` trailer requires `Sprint:`.

## A refused or failed assign still leaves a run

- The link is written before launch, so a refused assign leaves a failed run plus
  `weave:`, `assignee:` and `status:` frontmatter on the story. A linked story cannot be
  re-assigned.
- Start the existing run: `bashy weave start --run N --tool AGENT --max-runtime ...`, or
  resume: `bashy weave start --resume --run N --tool AGENT`.
- To unlink, edit the story frontmatter (`weave:`, `assignee:`, `status: todo`) and
  commit.
- Abandon a failed run by explicit ID. Never loop over `bashy weave list --all`; it lists
  other projects' runs.
- `weave reset` wipes the whole queue. It refuses arguments as of yoke fad4f0c5.

## Two paths to one repository make two story stores

- Sprint verbs run from two paths to one repository (a second clone, a symlinked path)
  register two story roots. `weave start` or `sprint assign` then fails
  "explicit story X resolves to 2 stores", the card double-counts and `sprint end` is
  refused for files in the stale checkout.
- Create the sprint from the checkout you will conduct from.
- Recover: `bashy sprint untrack N --repo <other root>`, then
  `bashy sprint goal link N GOAL --story ID --repo "$PWD"` per goal. For runs:
  `bashy sprint unlink N --repo <clone> --task K` per run, and `bashy sprint track N` from
  the main checkout for cards created in the clone.
- Never point `--repo` at a `git worktree` (go-git fails "resolve source HEAD: object not
  found"), nor at a checkout another weave run holds (the isolation guard refuses). Use a
  plain clone at the current origin head.

## What the worker sees

- The workspace is cloned from the local checkout's HEAD, not from origin. Sibling modules
  are that checkout's pins. Anything pushed to origin but not pulled locally is invisible
  to the worker.
- An uncommitted `bashy todo edit` never reaches a worker. Put constraints in the story
  note, then commit and push before `sprint assign`.
- A ruling that must reach every run goes on the card:
  `bashy sprint directive add <sprint> "..."`. Tell workers to read the current card with
  `git show origin/main:docs/todo/<id>-*.md` and to refresh each touched sibling from its
  public https URL.
- Worker sandboxes have no ssh key, so an ssh `origin` fails as "repository not found".
  Workers fetch public repositories over https. For a private repository the worker
  commits locally and the conductor pushes.
- A weave clone has no `origin` remote. Workers commit and never push; their contract
  overrides the brief.
- A story whose fix lives in another module cannot be built from the consumer's workspace;
  the worker returns only an inspection. Queue it in that module's checkout:
  `bashy weave add TITLE --points P --verify ... --body DESIGN`, then
  `bashy weave start --run ID --tool AGENT`.

## The trailer block in a run body

- `weave start` reads trailers from the run body and wants exactly one block:
  `Sprint: #N`, `Story: #SEQ` (the todo's number), `Story-ID: <12-char id>`.
- Zero or two `Sprint:` lines anywhere in the body are refused. Do not repeat them in
  house-rules text.
- There is no `weave edit`. Abandon the empty run and `weave add` again.

## Talking to a running worker

- `bashy weave say` to a headless run only queues ("no live delivery"). `weave say` to a
  finished run is delivered only on `--resume`.
- To change a running worker's constraints, abandon and relaunch.
- `bashy weave start --resume` on a submitted run hangs (todo dd5dcc93). To send review
  fixes, run the binding's pinned vendor CLI directly in the run workspace with the
  binding's model. The vendor's default binary may reject the model.
- A run started with `--clone` cannot be restarted (todo 08aaa70b). Queue a fresh run from
  a pushed branch.
- An agy worker stops at its 40-minute print cap and leaves a `wip(weave #N)` commit.
  Inspect it, then resume the run.
