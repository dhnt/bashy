---
id: 01a2933c-6709-75e3-9fa3-cc50f8ca3c08
seq: 82
form: page
type: gotcha
title: 'Vendor agent CLIs under bashy: managed pins, readiness checks, one-shot calls and per-vendor limits'
description: 'Explains that bashy launches its own pinned copy of each vendor agent CLI, how to prove a binding launches, how to override a pin on one host, how to make one-shot calls, and the measured limits of codex, claude, agy, muse and opencode. WHEN a vendor CLI reports "not installed", "model not supported", `400 model_not_found`, asks to sign in again, a session ends with "print timeout after 40m0s", or a reviewer agent runs commands on its own (keywords: bashy agent verify --live, bashy tool list, managed pin, overlay, codex exec, claude -p, agy login, opencode, muse, delegate, install-agent --mcp, bedrock)'
tags:
    - agents
    - vendor-cli
    - codex
    - claude
    - agy
    - opencode
    - fleet
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:39Z"
---

# Vendor agent CLIs under bashy

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

For quota errors follow the shipped page
`handle-model-rate-limit-and-quota-errors-429-switch-model-then-v`. For version checks see
`check-and-upgrade-vendor-assistant-desktop-apps-and-cli-agents-m`.

## bashy runs its own pinned copy

- Vendor agent CLIs (codex, claude, agy, muse, opencode) are installed by bashy itself on
  first launch, from a pinned, checksummed managed install.
- `bashy claude`, `bashy codex` and `bashy chat --agent agy-*` never run the PATH binary.
  The governed launch resolves a managed pin (`cli.managed.version` plus a per-platform
  checksum) and caches the vendor binary per version in the bashy cache directory
  (for example `bashy/bin/agy/<ver>/agy`).
- Versions can use different OAuth clients. An old managed copy asks for its own sign-in
  (60 s timeout) even when the PATH copy is signed in.
- A "model not supported" symptom usually means the pinned binary predates the model id.
- Manage the tools with `bashy tool list`, `bashy tool verify`, `bashy tool show`. Pins
  move with a bashy update.

## Prove a binding launches

- `bashy tool verify` ("not installed: not on PATH"), `bashy commands show` (not found)
  and `bashy claude -- --version` report the PATH copy. They are wrong for managed tools.
- The proof is `bashy agent verify --live --timeout 150s claude-<model>` (any binding
  name). It fetches and digest-verifies the pin on first use, makes one trivial model call
  and reports `ok`, `bad-model` or what is left, usually `needs-auth`.
- `bashy claude --model <m> --explain` prints the argv with the cached binary path at no
  token cost.
- List the model ids a build knows:
  `strings <binary> | grep -oE 'claude-(fable|opus|sonnet|haiku)-[0-9]+(-[0-9]+)?' | sort | uniq -c`
- Probe a fleet binding with `bashy weave fleet --fleet <name> --probe`.

## Override a pin on one host

- Until the installed bashy embeds a newer pin, write a host-local overlay:
  `tools/claude.yaml` (or `tools/codex.yaml`) in the bashy user config directory, with
  `overlay: true`, `name: claude`, and only `cli.managed.version` plus
  `cli.managed.assets.<plat>.sha256`. The merge is recursive, so only changed keys are
  needed.
- `bashy tool list` then shows RING `local`. Delete the overlay after the next update.
- A per-host model overlay is `bashy model set NAME --set ids.ycode=NAME`.

## One-shot, non-interactive calls

- `bashy codex -- exec --skip-git-repo-check -m <model> "Q"`
- `bashy claude -- -p "Q"`
- `bashy muse -- exec "Q"`
- Redirect stdin from `/dev/null` and use absolute output paths.
- opencode one-shots are refused by the unsafe-launch guard. Leave the guard alone.
- A read-only cross-vendor review that worked:
  `bashy delegate codex-<model> "Code review only..."` from the integration worktree.
  `bashy sprint review` only records a reviewer; it launches nothing.
- `bashy delegate` can refuse an agent as "not logged in" while weave runs it fine (todos
  645e29c8, ee15278c). Run that agent's review as a sprint story through weave.

## codex

- `codex exec` needs `--skip-git-repo-check` outside a trusted directory and
  `< /dev/null`, or it hangs on "Reading additional input from stdin".
- Probe a model first: `codex exec -m <model> "reply OK" </dev/null`. An account may refuse
  the config default with 400 `model_not_in_accessible_catalog`, and `bashy codex -- exec`
  may fail with `400 model_not_found` for models the signed-in account lacks. Switch model
  before switching vendor.
- codex has no plan mode and no mcp-server (use app-server).
- A steer into the codex TUI may not submit. Check within a minute that a turn started.

## agy

- Print mode has a hard 40-minute cap per session ("print timeout after 40m0s", exit 3).
  Background tasks inside the session count against it. Weave saves a `wip(weave #N)`
  commit. Inspect the WIP, then `bashy weave start --resume --run N --tool <agent>`.
- Headless sign-in on a Linux host: run `agy login` in tmux with `SSH_CONNECTION` set. It
  then prints a URL and waits for the pasted code instead of opening a browser.
- Voice is TUI-only. The tool died on long remote commands (about 98 s).

## opencode

- No one-shot probe.
- It self-upgrades through brew mid-session unless `OPENCODE_DISABLE_AUTOUPDATE=1`.
- Reviewers in auto mode (`bashy opencode -- run`) run `go test` on their own, and a shared
  `opencode serve --service` daemon can relaunch them after a stop. Brief them "read-only
  source review; run no go build/test/vet, containers or other commands", use a mode with
  the shell disabled, or paste the patch as text.
- Afterwards check `pgrep -fl 'go test|\.test '` and `lsof -a -p PID -d cwd`. Kill only
  children in your own clones, never the shared service.

## All vendors (measured 2026-11)

- No CLI has headless TTS. MCP sampling is deprecated.
- Third-party agent CLIs are seeded YAML data (rosters, role defaults, the per-tool unsafe
  spelling, gateway formats). genie (ycode) is the only builtin.
  `BASHY_FLEET_SEEDS=off` drops third-party tools; `roster` keeps them.
- A fleet seed marked `retired:` is built in but not active. Inspect `retired:` before
  describing what is supported. For new models read the tool's own id list first, then
  vendor pages.

## Bedrock

- Bedrock is opt-in seeds. muse cannot use it. agy uses it only through a gateway. genie
  uses Bedrock's `/openai/v1` with the key under `AWS_BEDROCK_API_KEY`.
- When checking a model endpoint for strict-JSON use, confirm the model does not emit
  `<reasoning>` in content or wrap JSON in code fences. Both break a strict decoder.

## genie

- `bashy genie --contained` exists (yoke e43c1967).
- The session LLM door is one fixed port (24566). Two doors cannot run together. Stop the
  installed one first and restore it with `bashy llm up --session`.

## Connecting a vendor tool to bashy over MCP

- `bashy install-agent AGENT --mcp` writes the local MCP entry (stdio; loopback HTTP also
  works).
- Muse silently ignores transport `streamable_http`. `streamable-http` works.
- Door-check without touching real config: Muse with `XDG_CONFIG_HOME=<scratch>`
  (`--provider echo` shows the handshake for free); agy with
  `install-agent agy --mcp --project` in a scratch workspace. Wrap the server command with
  a tee script to capture the JSON-RPC methods.

## Seats and bands

- A per-sprint seat is `bashy agent clone SEAT SEAT-sN`. It keeps the base seat free for
  mail. Remove a stray clone with `bashy agent rm NAME`.
- `bashy sprint accept` auto-promotes an agent's ladder level after 5 consecutive
  successes. That is the earned record, not the roster band. Seat a band with
  `bashy agent set NAME --set seat.band=4 --set seat.source=operator` (local overlay).
