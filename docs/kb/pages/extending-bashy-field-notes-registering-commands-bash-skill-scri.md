---
id: 01a2933c-6b9d-7557-ad22-81464a96e077
seq: 90
form: page
type: gotcha
title: 'Extending bashy, field notes: registering commands, Bash# skill-script traps and MCP'
description: 'Records how to register a missing command, what a Bash# skill-script consists of, the traps of fences, Go modules inside `.bsh` files and registered-command dispatch, and how MCP follows from a CLI verb. WHEN adding a command or tool to bashy, a `.bsh` skill-script loses its Go imports, a registered command behaves differently from adapter dispatch, or an MCP client or registry step fails (keywords: commands add, --set script, toolbox, apps, .bsh, ~~~go fence, ~~~pyproject, BASHPP_FENCE_FILE, go mod tidy, BASHY_SCRIPT_PATH, mcp serve, tools/list_changed, mcp-publisher, toolchain)'
tags:
    - commands
    - skill-script
    - bashsharp
    - mcp
    - toolbox
    - extend
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:40Z"
---

# Extending bashy: commands, skill-scripts and MCP

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The shipped pages `extend-bashy-small-verbs-bash-skill-scripts-shaping-hooks-and-th` and
`add-an-agentic-tool-to-bashy` are the guides. This page adds exact command forms and
traps.

## Grow bashy instead of working around it

- Missing a command: register one. One exists but does not fit: shape it
  (`bashy shape wish`, then `verify`, `preview`, `approve`).
- Check what exists first: `bashy commands --agentic`, and tools such as `bashy agent`,
  `bashy resource pressure`, `bashy resource queue`, `bashy otel ...`.
- Register a script you had to write, so other agents find it by name and over MCP:
  `bashy commands add NAME --set script='...' --set effects.0=read`
  `bashy commands set NAME --set synopsis=...`
- Other sources for `commands add`: `--set exec.0=PROG` and `--set download.url=...`.
- `bashy commands add` under a shipped verb name is refused. Use another name
  (`curl-host`, `ollama-host`).
- `bashy toolbox` (find, add, list, call, serve) and `bashy apps`
  (discover, suggest, add, build, shape, list, check) are the two ways an agent extends
  bashy. One agent extends it, and every agent on the host, and members it is shared with,
  get the tool.

## What a custom command is

- A custom command is a Bash# skill-script: one `.bsh` file that is both the command and
  its guide (a `~~~skill as guide` fence).
- When it needs Go (pty, syscalls, libraries) it carries a `~~~go` fence plus its own
  `go.mod`.
- A third-party package is declared in a fence, for example `~~~pyproject`. It never
  arrives as a bare script.
- Register it with `bashy commands add` or through bashy-defaults.
- Models to copy, in the bashy source tree: `examples/record/record.bsh`,
  `examples/satellite-member`, `examples/outpost-profile`, `examples/defaults`,
  `examples/freehand` (verbs run, shell, selftest, smoke).

## Toolchains are part of the install

- A bashy installation always has the Go toolchain, and a Bash# skill-script may assume
  every supported toolchain (owner, 2026-12-03). bashy provisions them.
- Do not design around "needs a Go toolchain" with prebuilt-binary detours. A missing
  toolchain is an install or venue defect. A test fixture that stages bashy must provide
  the toolchains too.

## Fence and module traps

- The Bash# manifest fence's `run` cannot take arrays, stream output or return a status
  (todo b9e5d7ea). Ask it for `BASHPP_FENCE_FILE` once and call the tool directly, for
  example `uv run --project DIR`.
- Never `go mod tidy` a module whose Go code lives in `.bsh` fences. Tidy cannot see
  fence imports and drops them, which breaks the embedded adapter. Use `go get` only and
  mark the requirements direct with a comment.
- `go install pkg@version` fails on modules with `replace` lines. Download, then build in
  the module directory.
- `bashy mod sync DIR` bumps only the root module's requires. Nested modules keep the old
  pin, and `bashy mod drift` does not flag them. An adapter verb built from a nested
  module then misses new flags (for example `unknown flag: --group`). After a producer
  bump run `GOWORK=off go get <module>@SHA` in each nested module that requires it.
- A registered command (for example `bashy research` =
  `bashy --bashsharp <src>/examples/...`) is not adapter dispatch, so `BASHY_SCRIPT_PATH`
  is unset. Tests that pass file paths by environment miss this. Smoke the command as
  registered.
- A skill-script `has=` probe uses `command -v`, which cannot see in-process applets. Do
  not declare `has=` for a tool bashy ships.
- Inside a Bash# script `git` and other shadowed names are bashy's. Resolve host tools
  explicitly.
- For cross-OS tools follow the Bash# tour's composition rules (chapters `07-commands`,
  `04-islands`, `10-windows`). Windows breaks on bare PATH tools, PowerShell outside a
  `~~~powershell` fence, `bash` calls and Go-fence scripts registered by `/c/` paths.

## Tests that register things

- Sandbox `HOME` and `BASHY_COMMANDS_DIR` in any test that runs a registering doctor.
- Do not isolate with a bare fresh `HOME`: Go caches rebuild there (1 to 5 GB per run).
  Pass the real `GOMODCACHE` and `GOCACHE` into the isolated home.

## MCP follows from the CLI

- Every capability is a CLI verb with data output. MCP comes nearly free from the verb's
  generated schema. Do not build a second implementation or a new REST surface for
  agents.
- `bashy mcp serve` watches the registered ring and sends `tools/list_changed`, so a newly
  registered command appears to connected clients.
- `bashy mcp serve --transport http` serves stateless Streamable HTTP at `/mcp` with
  `--outpost` identity auth.
- `bashy install-agent AGENT --mcp` writes a vendor tool's local MCP entry.
- `bashy mcp connect` gives a member a host-proxy identity for a shared site.

## Registering a server in the MCP Registry

- The registry's HTTP domain verification follows no redirects. An apex domain that
  answers 301 to another host cannot prove the domain over HTTP.
- Use DNS: `mcp-publisher login dns --domain <domain>`.
- Add the TXT record beside existing TXT records (for example SPF). Never replace them.

## Workflows

- `bashy workflow` ships shapeable YAML recipes (group-shaping, meeting, hand-off,
  share-and-shape, auto-issue-resolution).
- A step's `via` names a registered command. Credentials are bound at registration by
  secret name. A step's `actor` is the point of contact: admin, else owner.
- Budget per run: `workflow charge RUN UNIT=AMOUNT`, converted through a cost catalog.

## Reminders for small hosts

- `bashy lens` compiles on first use: 20 minutes or more on a fresh 2-vCPU host. Do not
  put `lens` on a hot path there. One watcher read its YAML subset with awk instead.
- `bashy dag help` is dag's own help. A step named `help` in your `dag.md` is never
  reached. Name the listing step `steps` and make it the default.
