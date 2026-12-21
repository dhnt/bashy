---
id: 01a2933c-54c0-736b-a73a-2c3fd3085298
seq: 49
form: page
type: runbook
title: 'Weave workers: dispatch traps, runtime caps, verify commands, merge recipe and salvage'
description: What a conductor needs to know to dispatch a weave worker, keep it alive, check its work and land it without losing commits; WHEN you run `weave add`, `weave start`, `weave pull` or `weave abandon`, a worker looks dead or was killed, a verify exits 143, or you merge a worker's submodule branch.
tags:
    - weave
    - workers
    - dispatch
    - merge
    - salvage
    - sprint
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:34Z"
---

# Weave workers: dispatch, runtime, merge and salvage

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## Dispatch traps

- `bashy weave add --from-todo` uses the STORY text as the run body and ignores `--body`. Put the final spec in the story before you dispatch.
- It also reassigns the story to the operator. Set the owner back with `--owner` before `bashy weave start --run N`.
- Dispatch needs a sprint link, and the story must be on an active sprint.
- Sprint rules must be in the story body before assign. Adopted stories carry no sprint rules, and a thread comment does not reach workers.
- When a story IS a core change, say so in its body. A standing "stop before core Go" paragraph stops the worker.
- Before any dispatch, count the live agents of that vendor with `bashy chat sessions`. The steward, pool seats and direct sessions count; the person's own session does not. Never start a fourth (owner, 2026-12-16). Idle sessions of parked sprints once overloaded a vendor for hours.
- On the dev box, run at most two worker runs per sprint and at most two or three headless runs in total.
- A codex sandbox has no network. Give stories whose tests need a remote Linux lane to another vendor.

## What every brief says

- On a dev box with limited resources (the first dev box): no VM, container or suite there. Workers run tests there unless forbidden; the disk filled to 100 percent twice.
- "Push producers yourself" if you want a push. Workers often do not push producers.
- No side clones. Submit through the harness.
- The `Agent:` trailer to use.
- For hosted-plane work: "edits only; no go build, vet or test of the hub locally". The conductor verifies on the gate host (owner, 2026-12-09).

## Runtime caps

- Runtime is fixed at launch. `--points 3` gives 48 minutes; `--points 8` gives 2 hours. The default cap of 1 h 20 min once killed 8 mutation shards.
- `bashy weave verify` has a fixed 10-minute cap. When the gate takes longer, merge by git.
- For remote work use `--points 8 --idle-timeout 25m`.
- Size a mutation run first: mutants times contract-run time divided by shards. Give long stories `bashy sprint assign --verify ... --max-runtime`.
- Scope agy worker stories to about 30 minutes and forbid long background verification inside the session. Its print mode is cut at 40 minutes. Heavy suites go to gate-host lanes run by the conductor.

## The verify command

- On a dev box with limited resources a weave `--verify` must be light: vet, build, or a trailer check. Never a suite.
- `exit 143` in verify means a watchdog killed a test run. A worker told to run tests looped against the watchdog: 35 kills in 10 minutes.
- A story's verify must not be satisfiable by the brief. A `grep -q` for a result line once matched the instruction text itself. Grep for a heading the brief never contains verbatim, for example with awk from a result heading.
- The conductor checks the real tests: push the worker's commit to a `review/...` branch, and on the gate host compare failing test names between base and candidate with `comm -13`, then run the new tests by name.

## Steering

- Headless workers take `bashy weave say` only at turn boundaries. A finished headless run ignores steer. Put the final spec in the story and restart, instead of piling up steers.
- Steer a live worker by appending to the story copy in its workspace before resuming.
- Unstick an interactive worker with `bashy chat steer ID --enter`.
- `bashy weave start --resume --run N --tool X` takes about 9 minutes and can spin (todo 5771d343).
- "isolation-violated" only means the live checkout changed. It is not a dead worker.

## Reading the worker bus

- Read the conductor's worker bus, not only direct mail. An inbox filter that skipped `conductor.N` hid a worker's question for 70 minutes. Drop only the "claimed" and "submitted" lines.
- `bashy mb post` needs `BASHY_AGENT=<seat>`.
- Peek without marking read: `bashy inbox --as NAME --peek`.
- A seat name shared by two sessions mixes their mail. Use a distinct instance name.
- Read `bashy inbox` between steps of a long verification.

## Workers and tests

- Where workers may not run tests (a dev box with limited resources), new tests come back unrun. Expect two to four test-defect rounds.
- Send the exact failure text back.
- Decide on the gate host whether a red is a test defect or a product defect before another round.
- Parallel workers on one package invent duplicate configuration. Give the second worker a named seam and the schema owner up front.
- A worker that cannot edit a sibling repository leaves a patch file. During the cascade: `git cherry-pick -n`, drop the patch file, apply the patch in the sibling.

## Merge recipe for a worker's submodule branch

1. Fetch the branch from the worker's workspace: `git -C <sub> fetch <workspace>/<sub> branch:branch`, or fetch it as `refs/salvage/...`.
2. Cherry-pick onto `origin/main` in a detached scratch worktree. The shared checkouts stay untouched.
3. Fix the `Agent:` trailer while cherry-picking.
4. Run the FULL packages touched. A narrow `-run` verify once hid 4 regressions. Run every package that touches the changed behaviour, not only the one edited: an outpost fix tested only in `internal/agent` broke `cmd/outpost` `TestTrustedUnitAppReceivesVerifiableIdentity`.
5. Fetch and rebase before each push. Other sessions push in the middle of a merge.
6. Push `<sha>:main`.
7. Pin with `git update-index --cacheinfo 160000,<sha>,<sub>`.

## Save commits before pull or abandon

- `bashy weave pull` deletes the worker workspace, and its submodule-side commits vanish with it. Save them first with `git format-patch` or a fetch to `refs/salvage/*`.
- `bashy weave abandon --force` refuses workspaces with dirty submodules.
- `weave pull` conflicts on submodule gitlinks when the live submodule lacks the branch's commits, or when stories were edited on main. Fetch first. Otherwise integrate by hand and run `bashy weave abandon --force --disposition superseded`.
- A timed-out run leaves a wip commit. Push its branch to a `salvage/...` ref, then queue a fresh run from the current head that names the branch as reference only.

## After each merge or release

1. Review every submitted run: merge it or send it back. Submitted runs pile up otherwise, and workspaces fill the dev box.
2. Mark accepted stories done with the landing commits.
3. Prove merged with `git cherry` or an ancestor check, then delete branches, worktrees and weave workspaces: `bashy weave abandon --disposition superseded`, then `bashy weave prune` (`--apply` to act).
4. Release each run's workspace as soon as it is merged. An umbrella run workspace is about 1.8 GB. Check `df -h /` at each landing.
5. Leave and report anything with unique unreviewed work. A branch whose commits landed under new SHAs is kept or saved as a patch.

## Check before filing a tooling story

- Check a tooling finding against a sprint that succeeded with the same tools. Of seven tooling stories filed once, five were conductor causes: a worker told to commit outside its workspace, a push that was forbidden, an existing `bashy weave wait` that was not used.
