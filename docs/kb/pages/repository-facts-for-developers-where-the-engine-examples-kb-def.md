---
id: 01a2933c-59d1-7528-8f3f-a6a8344b03db
seq: 58
form: page
type: fact
title: 'Repository facts for developers: where the engine, examples, kb defaults, command kinds and shapeware surfaces'
description: 'A map of facts that decide where a change must land: the engine module, examples compiled into the binary, the two kb stores, how a runbook is added, where "built in" is defined, typed MCP schemas, shapeware surface layout and the spec-to-source drill settings; WHEN you dispatch an interpreter fix, change an example app, add a kb page or runbook, answer "what is built in", lift a surface to shapeware, or set up a drill.'
tags:
    - repository-map
    - engine
    - examples
    - kb
    - shapeware
    - bashy
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:35Z"
---

# Repository facts: where things live

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## The engine

- bashy's shell and Bash# engine is the module `github.com/qiangli/bash`, mounted at `bash/` in the umbrella. It is not `sh/`. A fix in `sh` never reaches bashy.
- Check the consumer before dispatching: `grep qiangli/bash go.mod`.
- The repository split (the mixed engine, the Bash# front door, the product) is reference-only for now. Splitting the engine further is future work that needs fresh owner authorization.
- Shared engine or CLI changes need both the Bash and POSIX checks and the Bash# regression checks.

## Examples are compiled into bashy

- `bashy/examples/` is compiled into the binary through `internal/agentos/adapterembed`, which is generated. `TestEmbeddedAdaptersMatchSourceTree` fails when it is stale.
- Changing an example app means regenerating the embedded mirror in the same commit:

```bash
go generate ./internal/agentos/adapterembed
go test ./internal/agentos -run TestEmbeddedAdaptersMatchSourceTree
```

- Only `kb/defaults` is outside the binary. It is fetched from the release source pin.

## The two kb stores

- The umbrella store `docs/kb` reaches only agents working in that checkout.
- Product knowledge for every user goes into the bashy repository: `bashy kb add --dir kb/defaults`.
- After adding there:
  1. Delete the `journal.jsonl` it creates in `kb/defaults`.
  2. Diff `kb/defaults/index.md`. The generator rewrites the line of the page whose slug contains "sk-", because it is redacted as a secret. Restore that line by hand.
  3. Keep the `docs/kb` copy byte-identical.
- Shipped kb runbooks carry no sprint numbers, binding names or host names, and name the command a user types.
- The conform judge that bashy pins must have every lint rule the pages describe. After a conform change, check `dhnt/conform` in bashy `go.mod`.
- Copy a generic page from the umbrella kb (`docs/kb/pages`) to `bashy/kb/defaults/pages`.

## Adding a runbook

1. Write or extend a `.bsh` with a skill fence and tests against fakes.
2. Register it in `bashy-defaults` `DEFAULT_COMMANDS` if it is generally useful.
3. Add a short pointer page to both `docs/kb` and `kb/defaults`.

## What is "built in"

Start from code, not from memory:

- `src.ClassOf` and `CoreVerbs` in `yoke/pkg/src/class.go`.
- `commandKind` in `bashy/internal/agentos/commandkind.go`.
- Doc: `bashy/docs/commands-utils-tools.md`. Surface: `bashy/shapeware/command-kinds`.
- The rule: a util is an interpreter builtin, OR (class core AND NOT GNU-only).
- Applets live in yoke `cmds/<name>`.
- The minimal core is the nested module `github.com/qiangli/yoke/pkg/core`, guarded by `TestCoreModuleWithinBashSharpGraph`.

## Typed MCP tools

- They come from the existing cobra schemas: `cobraSchemas` in `bashy/internal/agentos/cobra_schema.go`.
- The CLI is the default surface and MCP comes nearly free. Add a cheap guard test. Do not add a new REST surface.

## User apps and shaped copies

- They are `bashy src` trees at `$BASHY_HOME/src/<name>`: real clones made with `bashy src fetch NAME --from URL|DIR`. Never symlinks or worktrees, because of Windows, portability, and shared push remotes.
- The fork tier is set with `bashy src upstream set --tier fork REPO URL`.
- A pull request goes to the repository that OWNS the path. Export a change with `bashy src patch export`.

## Shapeware surfaces

- A lifted surface is `shapeware/<surface>/` with `CONTRACT.md`, `SKILL.md` and `dag.md`.
- Standard gate targets: check, test, cert, mutate, alone (spec v0, section 5b).
- Spec: umbrella `docs/shapeware-spec-v0.md`. Exploration record: `docs/sprint-712-shapeware-exploration-2026-11-25.md`.
- Runbooks: `shapeware-lift-app`, `shapeware-issue-to-spec`, `shapeware-operate-from-dag`, `spec-to-source-drill`.
- Accept a story when its shapeware spec is met.
- Use `conform resolve` to resolve superseded spec entries. Never resolve them by hand.
- The contractor model is in `bashy/shapeware/paid-work/CONTRACT.md`.

## Spec gaps the drills keep finding

No drill failure traced to a builder's code; they were spec gaps. `conform spec check` lints for these before a build:

- a format stated but never demonstrated;
- rules given only by example;
- accessibility rules buried;
- undefined flags (for example `--fields`);
- no acceptance line for a page action;
- a missing stop verb.

## Spec-to-source drill settings

Each of these caused false fails when missing:

- Subject arms need a plain system shell: `BASHY_FORCE_AGENT_SHELL=0`, `BENCH_PLAIN_SHELL=1`.
- A prebuilt adapter cache.
- A guard that denies reads of the source tree.
- On macOS, Keychain opt-ins for vendor logins: `BENCH_CLAUDE_KEYCHAIN=1`, `BENCH_AGY_KEYCHAIN=1`, `BENCH_MUSE_KEYCHAIN=1`.
- The grader strips cached native binaries.
- Quiet cutoff: 1800 s.

Protocol points:

- Never assign judge or contract work to a subject binding.
- Probes, workers and runs share one plan quota.
- Fix the protocol before runs, and record changes as amendments.

## The showcase app repository

- github.com/dhnt/riverside-bikes, public, MIT. It is not an umbrella submodule.
- Layout: `spec/` shapeware specs, `main` reference build, `runs/<team>` branches, `results/`.
- Stack: Go server, TypeScript frontend, Bash# launcher.
- agent-bench keeps a thin pack that points at a pinned commit, so anyone can clone and reproduce.
- A scrubbed copy of the run conversation is published after each run.

## Page-only trials of a kb page

- Give a fresh subagent the task, the page text inline, and a wrapper that runs commands on a lane as a new account.
- It is a cheap proof, 2.5 to 4 minutes, that a page alone suffices.
