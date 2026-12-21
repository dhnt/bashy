---
id: 3bbc62b7ec36
kind: bug
title: 'bashy git parity: serve natively the documented forms agents use (diff, status <pathspec>, branch --contains, config scope, show -s --format), each identical to host git'
seq: 4948
status: done
priority: p0
labels:
    - git
created: 2026-12-21T09:30:17.483372Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T10:56:37.810504Z
closed_by: claude-opus5.5
---

Agent ran: git diff > patch in a yoke checkout with one modified tracked file, to save the edit as a patch. bashy git printed 'Working tree changes: M git/configcmd.go' (3 lines) instead of the unified diff git-diff(1) prints by default, so the saved patch was useless and git apply would fail. Expected: byte-identical unified diff to host git. Found while doing todo 8a10e79f.

## Consolidated story, 2026-12-21 (triage of Sprints 947 and 949)

On the owner's direction, the bashy git parity gaps found so far are one piece of work: the native engine (yoke `git/`, bashy `internal/agentos/git_verbs.go`) refuses or mis-serves a form that git documents. This story now covers each case below. One acceptance line per case: the bashy git output, stderr and exit status are byte-identical to host git for the form, with a test against host git.

Acceptance:
1. `git diff` (no arguments, unstaged changes) prints the unified diff git prints, and `git diff > p; git apply p` round-trips. (This story's original case.)
2. `git status --short <pathspec>` (and plain `status <pathspec>`) limits the output to those paths. (From 9864d15b, Sprint 947.)
3. `git branch --contains <commit>`, `-r --contains` and `-a --contains` list the branches whose tip contains the commit. (From 472edbb7.)
4. `git config --global --get K` reads only the global file (likewise `--local`, `--system`); an unset key prints nothing and exits 1. (From decd1287.)
5. `git show -s --format=<fmt> <commit>` works for a merge commit, `%cI` included. (From 0c9a6a50.)

Not in this story: `git checkout -- FILE` (0ddbe5a9) is already in review on its own branch and stays separate.

Checked on the new dev machine, installed bashy dev (7a203eb), in a scratch repository with a merge commit:
- `git diff`: bashy prints "Working tree changes: M docs/a.md, M top.txt"; host prints the unified diff.
- `git status --short docs`: bashy says "not served by the native git engine; retry with --external=true"; host prints " M docs/a.md".
- `git branch -r --contains HEAD` (yoke checkout): bashy says "not served"; host lists the remote branches. Plain `branch --contains` already matches.
- `git config --global --get <unset key>`: bashy prints "config: <key> is not set" with rc=1; host prints nothing, rc=1.
- `git show -s --format=%cI HEAD` on a merge: bashy says "not served"; host prints the date. `git log -1 --format='%H %cI %s'` already matches (native since the brief-4 work).

## Evidence copied from the consolidated items

9864d15b (Sprint 947, p0): Agent wrote: git status --short docs. Expected: short status limited to paths under docs, as git-status(1) documents (<pathspec>...). Got: 'not served by the native git engine; retry with --external=true'. Task: verifying files before a pathspec commit in the umbrella. Related live claim: story 850/2c557003917d (other git flag refusals).

472edbb7 (Sprint 949, p0): Agent ran: git branch -r --contains HEAD in a yoke checkout, to see whether a local commit was on a remote branch (git-branch(1) documents --contains <commit>). bashy git answered 'not served by the native git engine; retry with --external=true' and ran nothing. Expected: the branches (remote with -r) whose tip contains the commit, one per line, as host git prints them. Test against host git with local, remote and both (-a) forms.

decd1287 (Sprint 949, p1): Seen while fixing 8a10e79f. bashy internal/agentos git_verbs.go gitConfigCmd: a read calls outgit.ConfigGet("", key), which consults repo-local then global whatever --global says, so 'git config --global --get K' returns a repo-local value where git reads only the global file. For an unset key, bashy prints 'config: K is not set' on stderr; host git prints nothing and exits 1 (exit status already matches). Expected: --global (and --local, --system) scope reads as git-config(1); unset key silent with exit 1. Test against host git.

0c9a6a50 (no sprint, p0, 2026-12-13): native bashy git refuses 'git show -s --format=%cI <merge commit>' ('not served by the native git engine') and needs host git for 'git log -1 --format=...'. These are legitimate flags and forms that agents and release tooling use. It broke rc.55 release-dist (image bashy rc.52) on a merge-commit candidate (bashy 56388803). The release tool now reads commit time via go-git (bashy 64674e1c); the engine still needs the fix with a test per form against real git. Update 2026-12-21: the `log -1 --format` half is native now; `show -s --format` is still refused.

## Root causes (product defects)

1. The Bashy no-argument diff handler prints status entries. Yoke declines nonempty unstaged patches even though its stat and cached diff paths already build the trees and render patches.
2. Bashy interprets a single status operand as a repository. Yoke parses only flags, rejects operands and has no long status renderer for selected paths.
3. The branch filter walks ordinary tips but declines the entire listing when it encounters a symbolic remote ref such as origin/HEAD.
4. The typed config read drops the scope, and the dispatcher prints the returned missing-key error even when Cobra silences its own errors. Local and system selectors are absent.
5. Yoke rejects multi-parent commits before reaching the no-patch formatter, even though formatting requires no parent diff.

## Delivery evidence

The supervisor accepted Yoke 9096225b and Bashy 65b9d765 after gate-host vet, five focused engine tests, three green runs of the whole git package and all 25 Bashy TestGit cases. Bashy 492571db preserves the reviewed changes on pin commit d67ab915. The patch round trip and host comparisons passed. Outpost 8249097 and Ycode a66d9433 use the same Yoke revision. Standalone builds passed and all 65 pins matched.
