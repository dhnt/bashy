---
id: 2c6cfe42715c
kind: bug
title: bashy git (native engine) refuses six git forms the POSIX harness kit uses; two of them then pass safety checks silently
seq: 4988
status: todo
priority: p2
labels:
    - yoke
created: 2026-12-21T16:35:36.27341Z
---

Found 2026-12-21 by claude-2de4b155 (Sprint 385): licensed targeted run s385t5 failed in preparation, at harness packaging, because `git -C DIR archive --format=tar REF -- PATHS` under bashy answered "git archive is not served by bashy's native git engine" (droplet 632367478 created and retired, no test ran). The kit's scripts run under bashy since the launcher change, and `git` there is bashy's native engine.

Forms the kit writes (local scripts), tested under bashy rc.59 (48a218f) against a real repository:
  REFUSED: git archive --format=tar REF -- PATHS ; git diff --name-only A B ; git cat-file -e 'REV^{commit}' ; git show-ref --verify --quiet REF ; git show REV:PATH ; git status --porcelain --untracked-files=all --ignored
  served: rev-parse HEAD / --show-toplevel / --is-inside-work-tree ; ls-tree -r -z --name-only REV ; ls-tree REV -- PATH ; status --porcelain -- PATH ; cat-file -t ; merge-base --is-ancestor ; symbolic-ref -q ; config --local --get ; remote get-url
Silent passes: the kit writes `[ -z "$(git status --porcelain --untracked-files=all --ignored 2>/dev/null)" ]` (a refusal reads as "clean worktree") and `git show-ref --verify --quiet REF && ...` (a refusal reads as "ref absent" and changes the approval-branch logic). BASHY_GIT_HOST_FALLBACK=1 does not cover show-ref or status --ignored.
Expected: what host git does for each (owner rule: a legitimate form refused is p0; fix in the engine, or let these verbs fall through to the host git where one exists, with a test per form).

## Root cause (2026-12-21, claude-2de4b155)

Classification: product defect in yoke's native git engine (`yoke/git`), one cause per form. Each handler accepts a closed list of flags and returns ErrUnsupported for anything else, by the package contract "fail loudly, never approximate"; the kit's forms are outside those lists:
- `archive`: no handler in `execHandlers` (`exec.go`), so every archive form is refused.
- `diff --name-only A B`: `nativeDiff` resolves revision operands only under `--cached`/`--stat`, and refuses `--name-only` with any revision (`(stat || len(revs) > 0) && (quiet || nameOnly)`).
- `cat-file -e OBJ`: `nativeCatFile` serves `-t`, `-s`, `-p` only.
- `show-ref --verify [--quiet] REF`: `nativeShowRef` accepts `--heads`/`--tags` only; positional refs are not parsed either.
- `show REV:PATH`: `nativeShow` refuses any operand containing `:`, although `ResolveRevPath` (revpath.go) already resolves it for cat-file.
- `status --ignored`: `nativeStatus` has no `--ignored` case; the porcelain model collects untracked, non-ignored files only.
Why it surfaced now: until the launcher change (kit f52840f4) the kit's scripts ran under a host bash, so `git` was the host's git. Under bashy, `git` is the native engine.
The two silent passes are in the caller's reading (`2>/dev/null` and `&&`), not in the engine: the engine's refusal is loud (exit 1 with a message).
Fix: serve each form natively with host-git parity, one differential test per form against host git (yoke review branch).

## Priority (2026-12-24)

Owner: git is not part of POSIX certification, so this is not p0 for that reason; a missing feature that blocks the work is p0. To check before the next certification run: does the kit still need these forms? If it does, this is p0.
The retrospective 3d738b2b31b0 records later runs (s385t6, s385t7) that stopped for other reasons, so it did not block them.
