---
id: b0f815044232
kind: bug
title: bashy git refuses submodule update --init --recursive and pull --ff-only; script/bootstrap.sh fails on a host where bash is bashy
seq: 4942
status: done
priority: p0
labels:
    - git
    - onboarding
reporter: claude-fable5.2
created: 2026-12-21T08:24:25.952013Z
closed: 2026-12-21T10:17:39.228306Z
---

Found 2026-12-21 on a new macOS host with bashy v1.0.0-rc.57 installed and no prior setup, while building bashy from source by the kb route.

What happened:
- `script/bootstrap.sh` starts with `#!/usr/bin/env bash`. On a host where the bashy shim answers for `bash`, `git` inside the script is the bashy git applet.
- Its first command, `git submodule update --init --recursive`, exits 1: "git submodule is not served by bashy's native git engine. update --init [PATH...] runs natively; status, foreach, sync and the other forms need a host git (--external)". With `set -e` the script stops, so no submodule is hydrated and nothing can be built.
- Separately, `git pull --ff-only origin main` is refused: "unknown flag: --ff-only".

Both are documented git flags (owner rule 2026-12-05: a legitimate flag an applet refuses is a p0 product defect).

Cause: product defect in the bashy git applet. Classification by the agent on the new host; reproduced there by running the command alone.

Unblock used on that host: run the bootstrap under the system bash so the host git is used. That is not the fix.

Fix: serve `submodule update --init --recursive` natively (the script's exact form) and accept `pull --ff-only`, each with a test against git's documented behaviour. Until then the onboarding route in the kb page "build and shape bashy after installing it" fails on a bashy-only host.

## Progress, 2026-12-21

- `submodule update --init --recursive`: fixed in yoke `221d2f11`. go-git already recursed; the argument parser rejected the flag. Test `TestNativeSubmoduleUpdateInitRecursive` builds a three-level fixture and checks that the nested submodule is checked out only with the flag. It passed on the gate host. Pinned through outpost, ycode, bashy (`8235fa82`) and the umbrella.
- `pull --ff-only`: already accepted on main since bashy `8fd3574f`; the installed release on the new host predates it. No change needed.
- Left open: confirm on the new host with a binary built from these pins, then close.
- Seen on the gate host while testing, not caused by this change (fails the same way on the commit before it): `TestLogDatePlaceholdersParity` for `%cI`/`%aI` at a zero offset. bashy prints `Z`; the gate host's git 2.43 prints `+00:00`. Newer git prints `Z`. Cause class: the test compares against whatever git the host has, and git changed this output between versions. Not fixed here.
- Confirmed on the new host with a binary built from these pins: `git submodule update --init --recursive` and `git pull --ff-only origin main` both exit 0 through bashy's own git.
- The date-format test is fixed in yoke `c97693c2` (test defect: it now reads the older git's `+00:00` as the same value as `Z`). The whole `git` package passes on the gate host. Pinned through bashy `2b1295b5`.
- Still open: run `script/bootstrap.sh` itself under bashy on the new host once its installed bashy carries the fix.
- Second gap found by running `script/bootstrap.sh` under bashy on the new host: `git submodule foreach --quiet CMD` (the script's second git call) was refused. Fixed: the engine serves `foreach [--quiet] [--recursive] CMD` when its embedder supplies a shell (yoke `8f5ac2ea`), and bashy supplies itself (`8a9730f0`). Test `TestNativeSubmoduleForeach` passed on the gate host. A scratch build listed the umbrella's submodules with `$name` and `$sha1` and returned 128 on a failing command.
- Third gap, found on the new host: `git pull --ff-only` refused any fast-forward that moved a submodule pin while the superproject had an unrelated untracked file ("fast-forward touches submodule ..., which cannot be updated with a dirty worktree"). Cause: the hand-applied tree diff in `ffUpdate` refused every gitlink change. Fixed in yoke `4bde17d6`: the gitlink moves in the index and the submodule checkout is left for `submodule update`, as git does it. Test `TestPullMovesSubmodulePinWithUnrelatedUntrackedFile` checks the result against host git's own `status`; the whole `git` package passed on the gate host.

## Closed as fixed, 2026-12-21

Confirmed on the new dev machine with installed bashy dev (7a203eb), umbrella 17693e37: `script/bootstrap.sh` run directly (bash and git are bashy's) exits 0. It runs submodule update --init --recursive, foreach, the hook install and native `submodule status` to the end, and prints no recommendation lines. `git pull --ff-only origin main` with bashy's git fast-forwards, including across submodule pin moves with an unrelated untracked file present (yoke 4bde17d6). The last gap, native `git submodule status`, was closed as c1e46467 in Sprint 948. Check: `script/bootstrap.sh; echo rc=$?`.
