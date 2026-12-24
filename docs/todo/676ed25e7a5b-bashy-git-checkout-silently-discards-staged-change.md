---
id: 676ed25e7a5b
kind: bug
title: bashy git checkout silently discards staged changes, and -b moves an existing branch (data loss)
seq: 5165
status: done
priority: p0
labels:
    - git
created: 2026-12-24T05:56:55.386167Z
assignee: claude-opus5.6
sprint: 972
sprint_id: f06c6c92-db3b-5615-aabe-6278402c4fab
sprint_title: 'Shopify Shell and Pi: comparison published, both connected in examples, two shaping gaps closed'
closed: 2026-12-24T07:46:26.479803Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-24T07:13:04.154081Z
---

Observed on bashy main 9de61f1, 2026-12-23. With a modified tracked file and a new file both staged, 'git checkout -b x' prints 'Switched to branch' and exits 0, but the modified file is back at HEAD and the new file is deleted from the working tree and the index. Host git keeps both. 'bashy git switch -c x' also keeps both. With unstaged changes, 'checkout -b' refuses ('worktree contains unstaged changes'), where git carries them over. Reproduce: init, commit f=one; echo two >> f; echo new > g; git add f g; git checkout -b x; cat f g. Expected: creating a branch at HEAD never touches the index or the working tree. Fix with a test for staged, unstaged and untracked changes, for -b and -B. Until fixed, git switch -c is the safe spelling.

## Root cause (2026-12-23, claude-opus5.6)

Classification: product defect, in yoke `git` and in the bashy front door. Present since the git command was added (bashy 60258821); not a recent regression.

Compared with host git on 5 kinds of local change (staged, unstaged, untracked, staged deletion, staged plus unstaged) x 16 forms of checkout and switch, 160 lines, bashy 9de61f1 / yoke b998cf5e: 105 equal, 15 where bashy succeeded but the result differs (14 lose staged work), 40 refused where the result differs.

The loss is wider than the title:
- Plain `git checkout BRANCH` also discards staged changes and staged deletions, including where host git refuses because the target branch changes the same file.
- `git checkout -b EXISTING` does not refuse. It moves the existing branch to HEAD, so its own commits fall off the branch. Host git: "fatal: a branch named 'work' already exists".
- A refusal is not harmless: with unstaged changes, HEAD has already moved to the new branch, or is left detached, and the index may be changed.
- `switch` lost nothing in the matrix; it refuses forms host git serves.

Causes:
1. Two implementations. The front door (`bashy/internal/agentos/git.go`, gitCheckoutCmd) calls the library function `Checkout` in yoke `git/git.go`. The argv handler `checkoutNewBranch` in `git/exec_read.go`, which checks first and rolls back, is reached only by `switch`. The fixes for e43f184f (start point) and 4751f0e5 (switch -c) went into the handler, so checkout never got them; `-B NAME START` is still refused by the front door's one-argument rule.
2. Both the library function and the handler's plain-branch path end in go-git `Worktree.Checkout` without Force. That is a MergeReset, which checks for unstaged changes only, then resets the index and the changed files to the target commit. Staged changes are not checked, so they are overwritten.
3. go-git moves HEAD before that check, and the library function restores nothing when it fails, then retries the name as a revision, which detaches HEAD.
4. With Create set, the library function writes the branch reference without looking whether it exists.

Fix: one checkout path for the front door and the engine. Work out every path that differs between the current and the target commit first; refuse, naming the files, if one has staged, unstaged or untracked work; otherwise change only those paths, and move the references last. Paths that do not differ are never touched.

## Submission (2026-12-23)

- yoke branch `s972-676ed25e`, commit `4a81b75`; bashy branch
  `s972-676ed25e`, commit `847aeea`. The bashy branch builds once its yoke
  pin carries `CheckoutArgs`; it was tested against the yoke branch through a
  temporary modfile.
- Correction: the comparison has 80 cases, not 160. Stray error lines of the
  script were counted as equal cases. Before the fix: 25 equal, 15 succeeded
  with a different result (14 of them lost staged work), 40 refused with a
  different result. After: all 80 equal, run with the built binary.
- yoke `git`: whole package green on macOS. `TestCheckoutKeepsLocalWork` has
  378 cases against host git (18 local states, 21 forms); before the fix 233
  of its then 342 cases failed. `TestCheckoutSpecialStatesMatchHostGit` covers
  another worktree, detached HEAD, an unmerged index, exec bit, symlinks, a
  nested repository and names that differ in case.
  `TestCheckoutPartialWriteKeepsHead` breaks a write half way and restores
  from the message.
- Callers of the library `Checkout`: `pkg/shape/verify` (verify.go) and
  `pkg/src` (fetch, upgrade, patch, branch, pr, declare): green. Callers of
  the engine's checkout: `pkg/weave`, `pkg/feed`, `pkg/sdlc`: green. Outpost
  calls the library in `git checkout` (cmd/outpost/git.go) and in `build`
  (build.go): its `TestGit*` are green against the yoke branch, and the built
  binary keeps staged work on `checkout -b` and refuses a conflicting switch
  with nothing changed. Outpost gets the fix with its next yoke pin.
- `pkg/shape` has one red test, `TestProfilePageVerifyRefusesCandidateFixtures`.
  It fails the same way on the base commit (todo `92fc2509ba0c`).
- bashy `TestGit*` green, with `TestGitCheckoutKeepsLocalWork` new.
- Visible change: the front door prints git's messages and exit codes. Four
  older assertions that named the old refusal or wording were updated, and
  one test now breaks an object to make a write fail, because an empty
  directory in the way no longer does.
- Not run yet: Linux (the test binary is cross-built) and the agent-identity
  judge. Both wait for the gate lane.
