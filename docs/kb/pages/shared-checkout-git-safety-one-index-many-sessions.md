---
id: 01a2933c-53a1-796a-890c-6cd57c02ec0c
seq: 47
form: page
type: gotcha
title: 'Shared checkout git safety: one index, many sessions'
description: 'Git recipes for a checkout that several agent sessions use at once: stage and commit in one command, push through a temporary worktree, no stash, no reset, branch checks in submodules; WHEN you commit or push in the shared umbrella checkout, a push is rejected, another session''s files are staged or dirty, a submodule is on a non-default branch, or a weave run is working in the tree.'
tags:
    - git
    - shared-checkout
    - umbrella
    - worktree
    - submodules
    - weave
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:34Z"
---

# Shared checkout git safety

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

Several sessions share one working tree, one index and one stash list. Each rule below comes from work that was lost or published by mistake.

## Before you touch the tree

- Run `bashy weave list` in the checkout. If a run is `working`, do not edit or commit there. A change marks runs "ISOLATION VIOLATED" and `weave pull` then needs `--force`. `bashy todo add` and `bashy todo edit` write into the checkout too.
- Use your own weave workspace or a scratch worktree off `origin/main`. Set `BASHY_WEAVE_GUARD=off` only for docs and todo bookkeeping.
- Before sprint work, check whether a peer session already holds the stories. Sessions that share one seat identity cannot see each other through the inbox or the lease, and parallel edits in one worktree overwrite each other:
  - list peer sessions;
  - `git branch --list '*s<N>*'` and `git worktree list` in each target repository;
  - if a peer owns the work, message it and stand down. Do not mark the shared seat's inbox read.
  - A managed foreman session (`bashy foreman serve sprint-N-manager`) that stands down uses `bashy sprint handoff N -m ...`.

## Stage and commit in one command, with explicit paths

- `git add <files> && git commit -F msg -- <files>`. A peer's `git commit` sweeps in whatever you left staged.
- Check `git diff --cached --stat` before and `git show --stat HEAD` after.
- Name the exact files you created or edited. Never derive the list from a directory filter such as `git status | grep docs/todo/`.
- Never run `git reset -- docs/todo` wholesale.
- If your commit swept in a peer's files: `git reset --soft HEAD~1 && git reset && git add <mine> && git commit`. Tell the peer whose staging you disturbed.
- If a peer's commit swept in yours, do not rewrite their commit. Message them with the split recipe.
- Gitlink bumps are the exception to pathspec commits. See the page on pin sync traps.

## Never use `git stash`

- The stash list belongs to the repository, not the worktree. A failed pop can drop your stash, and the retry applies another session's.
- Use a patch instead: `git diff > patch; git checkout -- files; git apply patch`. Or use a second worktree.
- Never symlink a submodule path inside such a worktree. A worktree needs real submodule clones.

## Never reset, pull or fast-forward over other sessions' work

- Never reset or fast-forward a shared checkout that holds other sessions' uncommitted work.
- Never edit a clone while a run holds it.
- Never copy a file out of a clone with an unresolved merge. Conflict markers were once pushed to umbrella main that way.
- Never copy files from the shared checkout into a fresh worktree to commit them. The shared checkout can be behind origin, and the copy silently reverts newer content. Apply only the diff onto origin's version, and check `git diff --stat` for unexpected deletions before pushing.

## Push rejected: replay in a temporary worktree

Use the system git for this.

1. Replay and push:

```bash
t=$(mktemp -d)/um
git -c submodule.recurse=false worktree add --detach $t origin/main
git -C $t cherry-pick <my-commit>
git -C $t push origin HEAD:main
git worktree remove --force $t
git ls-remote origin main        # confirm
```

2. Move the local branch: `git update-ref refs/heads/main <new> <old>`.
3. Paths that the remote commits added now show as staged deletions. List them with `git diff --cached --name-only --diff-filter=D HEAD`, then `git reset -q -- <path>` for each.
4. Paths that the remote modified: if `cmp <(git show OLD:p) p` reports equal, run `git checkout HEAD -- p`. Otherwise leave the file and report it.
5. End with `git status -sb` showing `main...origin/main` and only other sessions' edits.

Related points:

- Use `reset --mixed origin/main` only when the index is clean. Never stage a submodule in this flow.
- Land a worker's docs commit the same way: `git fetch <workspace> agent/weave-issue-N`, then cherry-pick in the temporary worktree.
- When another sprint's weave holds the shared checkout, commit from a clean umbrella clone.
- Remove scratch worktrees of the umbrella after use. They make the story stores ambiguous, and sprint verbs then resolve the wrong store.

## Before `git push` from the shared checkout

- Check `git status -sb` for other agents' unpushed commits. The provenance hook only warns, so a push publishes them too.
- `bashy sprint assign` and `bashy sprint accept` write story status only into the shared checkout. The manager must publish it to origin.
- Commit to the umbrella from a worktree on `origin/main`, not from the shared checkout's local main.

## Submodules: check the branch before committing

- Compare `git -C <sub> rev-parse --abbrev-ref HEAD` with `origin/HEAD`. A non-default HEAD is another agent's work in flight, and `push origin HEAD:<current>` would publish their unpushed commits.
- If they differ: commit in a detached worktree off `origin/<default>`, push to the default branch, and set the umbrella gitlink with `git update-index --cacheinfo` so the other checkout stays untouched.
- Review code on `origin/main` in a fresh worktree, never on the umbrella's pinned submodule checkout. The pin can be behind main; a review once reported a defect that was already fixed.

## Integrating a worker branch

- Before rebasing, run `git log --merges origin/dev..BRANCH` (use the real base). `git rebase` silently drops a merge commit that carried real work. If the base is already an ancestor, fast-forward.
- Diff `FETCH_HEAD..HEAD` per submodule before pushing a worker's branch. A worker that built on a stale base silently reverted newer main commits.
- `FETCH_HEAD` is per worktree. Fetch inside the linked worktree before `git checkout --detach FETCH_HEAD`, or the tree silently stays old.

## Two conductors on the same modules

- Agree a protocol: post the SHA before each merge to main, hold while the other's post-merge gate is red, and the second pusher rebases.
- Do not move a live checkout that carries another session's uncommitted story edits.
- Take one pin claim at a time.

## Closing a sprint against a stale shared checkout

Only with the owner's go:

1. Check that every uncommitted or untracked file equals origin: `git diff --quiet origin/main -- F`.
2. Save the few that differ, and any local-only commit, as patches.
3. Fast-forward the clean module checkouts.
4. `git reset --hard origin/main`.
5. Remove the worker clone, then unlink, track and end the sprint.

## Small traps

- GitHub pushes sometimes fail with "fatal error in commit_refs_rules". It is transient on the GitHub side; one retry works.
- A script that runs under bashy uses the shell's pure-Go git. Push a release tag with the system git.
- yoke has no scrub hook, and the hook does not run inside a weave workspace. Grep for host names before committing to yoke or bashy and before pushing a worker's result text. In public story text name hosts by role; the umbrella pre-commit gate refuses a host name even as an alias. Docs use a placeholder such as `gatehost`.
- Map a Story-ID to its `seq` with an explicit per-file lookup. One `grep -h` across a glob prints in glob order.
