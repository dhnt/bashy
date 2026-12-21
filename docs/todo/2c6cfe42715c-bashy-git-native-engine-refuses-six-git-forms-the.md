---
id: 2c6cfe42715c
kind: bug
title: bashy git (native engine) refuses six git forms the POSIX harness kit uses; two of them then pass safety checks silently
seq: 4988
status: todo
priority: p0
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
