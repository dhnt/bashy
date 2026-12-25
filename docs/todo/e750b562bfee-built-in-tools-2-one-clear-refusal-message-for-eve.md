---
id: e750b562bfee
kind: enhancement
title: 'Built-in tools 2: one clear refusal message for every tool'
seq: 1798146023
status: todo
priority: p1
labels:
    - coreutils
created: 2026-12-25T01:38:06.714352Z
sprint: 981
sprint_id: 7dd9d066-2a87-5844-80db-5ad7880a9708
sprint_title: 'Built-in tools: one rule, nothing ignored, nothing half right'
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
