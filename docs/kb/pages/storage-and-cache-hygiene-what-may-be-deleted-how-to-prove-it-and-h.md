---
id: 01a2933c-5943-7d2b-b632-cb5fc9e84b79
seq: 57
form: page
type: runbook
title: 'Disk and cache hygiene: what may be deleted, how to prove it, and how to coordinate first'
description: 'Rules and commands for reclaiming disk on the dev box and the gate host without destroying another session''s work: Go build cache versus module cache, temp leftovers, weave workspaces, list-then-delete, bundling before mass cleanup, and the leave-no-litter checklist; WHEN disk is low, a build fails with exit 75 or "[build failed]", you are about to delete a cache, temp directory, branch, worktree or scratch folder, or you finish a sprint.'
tags:
    - disk
    - cache
    - cleanup
    - go-cache
    - weave
    - safety
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:35Z"
---

# Disk and cache hygiene

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The page `sprint-wrap-up-cleanup-leave-a-clean-state-for-the-next-sprint-m` owns the full wrap-up sequence. This page is the rules for deleting safely.

## Symptoms of a full disk

- A `go test` exit 75 in bashy `internal/agentos`: the 2 GiB free-disk floor, not a code failure.
- A transient outpost "[build failed]".
- Every worker failing for venue reasons.
- The dev box fills from Go caches and test leftovers at about 20 GB per hour with three workers. A temp HOME without `GOMODCACHE` fills it faster, because each throwaway home gets its own module cache.

## Go caches

- **Never clear the Go MODULE cache.** Modules cost metered downloads (owner, 2026-11-23).
- **The Go BUILD cache may be cleared** when disk is low, only when no weave run is active and after a board post. A concurrent `go build` fails reading a deleted cache entry.
- Use `GOCACHE=<dir> go clean -cache`. A bare `go clean -cache` hits the default cache, not a private `GOCACHE`.
- Clear a private verification `GOCACHE` when its batch ends.
- Managers prefix their own `go` commands with `GOCACHE` pointing at the shared weave Go build cache, `weave/.go-build-cache` under the bashy home. Reviews and pin syncs otherwise duplicate about 20 GB of the same packages in the default cache.
- Read-only Go module copies inside test homes need `chmod -R u+w` before removal.

## Where the space really is on a macOS dev box

- The largest reclaim is test and build leftovers in the system temp directories: stale `go-build*` from killed builds, and throwaway test homes each with its own module cache. Tens of GB accumulated there repeatedly. The build caches are second.
- `bashy weave prune` may report 0 while those directories are full.
- Chrome's `code_sign_clone` directories are APFS clones. Deleting them frees nothing.
- Built CLI adapters and a running outpost's cache are in use and cannot be removed while sessions run.

## Deleting temp leftovers

Delete only POSITIVELY IDENTIFIED build and test outputs, by known pattern:

- `go-build*`, `zeb_def_ipc*`, `interp-bin*`, `yoke-meet-home*`, `yoke-meet-shims*`, `*.test` binaries, `Test*` and other `t.TempDir`-style names.

Leave anything named for a sprint, an issue, a person or a session. Age plus no open handle does not prove a directory is disposable; other sessions' scratch was deleted that way.

Before deleting:

1. Post on the board and read the inbox.
2. Require that no file anywhere inside is newer than N hours: `find DIR -newermt ...` or `-mmin -N` over the whole tree. A directory's top-level mtime is not proof. About 90 minutes to 2 hours has been used for stale `go-build*` and `Test*` entries.
3. Require that no process has its cwd or an open file inside: `lsof +D`.
4. Record the path, the scope, and free space before and after.

## A delete command never contains its own listing

- List, read the output, decide, then delete in a later call. List-and-delete in one command twice destroyed release evidence and an unbranched git bundle.
- Before removing a scratch folder, search it for `*.bundle` and `*.patch`, and check every git repository in it with `git cherry` against a freshly fetched base.
- Treat anything named evidence as the owner's.
- Name a folder's real contents before proposing its deletion: `du -sh */*`. Never describe by guess. A "cache" turned out to be a VM disk, and a "one-time migration copy" was preserved migration evidence.

## Shared build cache on a shared host

- Deleting from a shared build cache needs the active conductor's answer first, or proof that nothing is building. mtime age is not proof of non-use.
- An announcement followed at once by the action is not coordination. Post the plan, wait, act, then record path, command and free space before and after.
- Prefer `go clean -cache` when nothing runs.

## Gate-host housekeeping

Disk housekeeping on the gate host is the agent's decision (owner, 2026-12-13), under these limits:

- Clean only when no build, gate or podman run is in progress. Never clear the shared build cache in the middle of a run.
- Safe without asking: unused podman images, stopped containers, the Go build cache, your own dist roots.
- Keep the locked `bash53-conformance-hermetic` image and the current build image.
- Check unused volumes against live lanes.
- Check before touching another session's work, and announce through `bashy mb`.

## Workspaces: delete by default

(owner, 2026-11-21)

- `sprint grade` checkouts and weave workspaces are removed as soon as the result is recorded. Leaked grade checkouts once ran the dev box out of disk and swap.
- Retention needs an explicit `--retain` with an owner and a reason. Closing a story or sprint deletes anything retained.
- Never discard commits that exist nowhere else. Push the branch, or prove with `git cherry` first.
- Remove a worktree or branch only after `git cherry` shows nothing unique. A branch whose commits landed under new SHAs is kept or saved as a patch.

## Before a mass cleanup: bundle

- Bundle everything with unique commits before deletion: per-repository ref bundles, workspace bundles, uncommitted patches, and a manifest. Later sprints may need old run tips.
- Restore with `git fetch <bundle> 'refs/*:refs/restored/*'`.
- Look in the archive before saying work is lost.

## Leave no litter after a sprint

(owner, 2026-12-14)

The repositories are shared. Every stray branch, ref or worktree is overhead for other agents. Before reporting a sprint done, remove everything it created, and verify by listing with the host git (`git branch`, `git for-each-ref refs/salvage`), not by the cleanup command's own output.

Checklist:

1. Local branches in every repository touched, after proof by `git cherry`, an ancestor check or a tree diff.
2. `refs/salvage/*` created by `weave abandon` of the sprint's own runs. Identify them by the tip trailer `Sprint: #N`. The automatic `KB.md` weave(auto) commit is never merged and does not block deletion.
3. Scratch worktrees, then `git worktree prune`.
4. Worker files in temp directories, VMs and containers, scratch files.
5. Gate-host directories and claims.
6. `git ls-remote origin | grep sNNN` shows no pushed branches.
7. List what was removed in the final report.
