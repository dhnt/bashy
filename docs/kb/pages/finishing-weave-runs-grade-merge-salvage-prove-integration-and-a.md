---
id: 01a2933c-68bf-7c67-bb58-619261082fb8
seq: 85
form: page
type: runbook
title: 'Finishing weave runs: grade, merge, salvage, prove integration and abandon without losing work'
description: 'Gives the merge path for a weave run, how to fetch a worker''s commits from its workspace, how to prove a "salvageable" run is already integrated, and what `weave abandon --force` keeps and destroys. WHEN merging or closing a weave run, `weave pull` fails "not our ref", a run shows "needs steward" or SALVAGEABLE forever, abandon refuses or prompts, or KB.md conflicts across runs (keywords: sprint grade, sprint merge, weave pull, weave salvage, weave abandon, --disposition superseded, refs/salvage, git cherry, KB.md, reads.jsonl, weave gc)'
tags:
    - weave
    - merge
    - salvage
    - abandon
    - sprint
    - git
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:39Z"
---

# Finishing weave runs: grade, merge, salvage and abandon

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

Workers commit in their workspace and never push. The conductor owns review, merge and
publication. Carry the seat and lease on every verb (see the page on the sprint seat).

## The merge path

1. Grade: `bashy sprint grade N --run "REPO#ID" --gate "(...) > LOG 2>&1" --allow-test-change GLOB`.
   Grade gates the merge. It flags test-file edits as tamper unless each is named with
   `--allow-test-change`.
2. Merge: `bashy sprint merge N --run "REPO#ID" --into "$PWD"`. The target must be clean.
   `sprint assign` and `sprint accept` rewrite story files under `docs/todo` in the live
   checkout, so commit those first.
3. Or pull: `BASHY_AGENT=<the run's agent> bashy weave pull N`. Without that identity the
   merge commit is attributed to the conductor or "unknown" and the scorecard auto-fails.
4. Push, then `bashy sprint submit ... --as <recorded holder>` and `bashy sprint accept`.

- `weave pull`, `weave kill` and `weave abandon` prompt y/N. Pipe `echo y`, or pass
  `--yes` to abandon.
- A killed run merges through `weave salvage` (which counts as a manager-direct delivery
  on the scorecard).

## Fetching a worker's commits by hand

- A weave clone has no `origin`. Fetch from the workspace path:
  `git fetch <workspace>/<repo> <full-sha>:refs/salvage/...`
- Review, push, then `bashy weave abandon N --disposition superseded --force --yes`.
- When the run was abandoned, accept needs `sprint submit --as WORKER` first. Accept
  checks the recorded holder; read the assignee on the story.
- Brief a continuation worker as `git merge --no-edit <full sha>` of a commit that is
  already local to its workspace.
- Check the workspace for local branches before abandoning.

## `weave pull` fails "not our ref"

- Cause: the worker re-pinned after rebasing its producer commits, so the pinned SHAs no
  longer exist on the remote.
- Merge by hand in a clean `git worktree` off the origin head with
  `-c submodule.recurse=false`, set the submodule pins to the pushed SHAs, then
  `bashy weave abandon N --disposition superseded`.

## Generated files that conflict

- Weave auto-commits drag `KB.md` and `docs/kb/reads.jsonl` along, and they conflict
  across runs. `journal.jsonl` and `reads.jsonl` are committed ledgers: merge them as line
  unions.
- On a `KB.md` conflict keep the main branch's copy.
- Accept is blocked by a `KB.md` change in the run workspace (todo a363af5a). Restore it:
  `git -C WORKSPACE checkout -- KB.md`, after `sprint claim N STORY --owner ME --force`
  and `sprint submit --as ME -m evidence`.
- The `weave(auto)` commit can sweep in auto-filed todos and `KB.md`. Cherry-pick only the
  real commit.

## Run status is per repository

- A superproject-queue run whose commits are only in submodules is marked "failed". Check
  the submodule log before believing it.
- Two runs cannot share one story.

## "needs steward" and SALVAGEABLE: prove integration

`bashy weave list --all --json` reports `salvageable` and `unmerged_commits` as commits
ahead, not as patch equality. Runs merged by cherry-pick or rebase, or whose only
leftovers are one-line `weave(auto)` KB.md commits, show as salvageable forever.

Prove each run:

1. `git -C <repo> fetch <workspace> <branch>:refs/salvage/check-N`
2. `git cherry <base> refs/salvage/check-N`. A `-` line is integrated.
3. Inspect each `+` with `git show --stat`. A real code `+` stays and is reported.
4. Delete the temporary check refs.

## Closing a proven-integrated run

```
bashy weave abandon N --force --yes --disposition superseded --reason "..." --plain --quiet
```

- Without `--yes` it prompts and cancels. `--no-input` is not the flag.
- `--force` saves `refs/salvage/abandoned-N` in the live repository.

## What `abandon --force` destroys

- It preserves only the superproject tip. Submodule commits that exist only in the run
  workspace are destroyed with it. Real work was lost this way.
- Before abandoning, in the main checkout, for each submodule with unpushed commits:
  `git -C <sub> fetch <workspace>/<sub> HEAD:refs/salvage/run-<N>`

## Leftovers

- An already-abandoned run whose workspace directory survives still counts, and abandon
  refuses ("run child termination remains"). Verify that the workspace HEAD equals the
  salvage ref and the tree is clean, then remove the workspace directory.
- A worker's workspace claim outlives its run. Clearing it needs `BASHY_CLAIM_FORCE=1`
  (audited).
- `bashy weave gc` reports state roots for repositories that no longer exist. Applying it
  is the operator's call.
