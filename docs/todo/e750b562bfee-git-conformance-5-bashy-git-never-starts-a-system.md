---
id: e750b562bfee
kind: enhancement
title: 'Git conformance 5: bashy git never starts a system git; one clear refusal message'
seq: 1798146023
status: done
priority: p1
labels:
    - coreutils
created: 2026-12-25T01:38:06.714352Z
assignee: pool-sifdlqtlfejmlwze
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
closed: 2026-12-29T17:23:46.945166Z
closed_by: pool-sifdlqtlfejmlwze
---

In the shared option parser: non-zero exit, nothing changed, names the option and the supported bashy form where there is one, never the system's tool. One test over all tools that a refusal changes no file. Plan: docs/plan-one-rule-for-built-in-tools.md

Also: `bashy git` still hands some forms to a system git, and its refusal tells the caller to retry with `--external=true`. Both go against the rule. List every such place first; removing one that is in use needs our own git to serve the form.

## Where bashy git still starts a system git (2026-12-24, list only)

In `bashy git` itself, through one door (yoke `git/external.go`):

- Without being asked, when our engine does not serve the form: `ls-remote`; `log` with `--format=` or `--pretty=`; `diff --cached --name-only` (yoke `git/exec.go`).
- Without being asked, after an HTTPS server asks for a login: `git credential fill` (yoke `git/credential.go`).
- Without being asked: the `git diff` command in bashy `internal/agentos/git.go` (lines 1047 and 1085) allows it for every form with an option, a path or a single revision that our engine does not serve.
- On request: `--external`.
- Error texts that point to a system git: "retry with --external=true", "needs host Git but no git binary is on PATH", "put a real git first on PATH".

Other commands that run a git program, not our engine:

- `bashy git-scm`: the system git; on Windows a pinned download (yoke `external/gitscm`).
- weave and sprint workspaces: 93 call sites in 20 files of yoke `pkg/weave`.
- `todo` freshness check (yoke `pkg/todo/freshness.go`).
- the feed's git store (yoke `pkg/feed/gitstore`).
- loom (yoke `external/loom/git.go`).
- shape promotion: `/usr/bin/git` first, then PATH (yoke `pkg/shape/promotion.go`).
- sdlc push and git steps (yoke `pkg/sdlc/sdlc.go`).
- the go-git file transport: `git --exec-path` (yoke `external/go-git`).
- bashy `internal/agentos/repairprofile.go` and `linuxsync.go`: plain `git`, from PATH.
- Tests and examples: `tools/bash53suite`, `tests/*-e2e`, the website example's version file.

Found by reading the code; not each one was run.

## Moved to Sprint 980, 2026-12-26

Owner, 2026-12-26, on "bashy git still uses the computer's own git for some commands": "add to the sprint 980". Sprint 981 is closed; story 3 here (31da2d121df8) uses the refusal message of this story.

Done when:
- no form of `bashy git` starts a system git unasked: our engine serves it, or it is refused, non-zero, with nothing changed and no error text that points to a system git;
- forms in common use (`ls-remote`, `log --format`, `diff --cached --name-only`, login for an HTTPS server) are served, not refused;
- a test runs these forms with a stand-in `git` first on PATH and proves that it was never started.

To decide in the story, not assumed: `--external` (on request) and `bashy git-scm`. The internal callers in the list (weave, todo, feed, loom, shape, sdlc) are a separate, larger step; list what each needs, do not change them here.

## State, 2026-12-28

Partly done. A system Git is started in fewer cases than before. Open: main still starts it for `git credential fill`, and through the door in git/external.go. List each case that is left, then decide.
