---
id: 01a2933c-6d51-732c-a083-d385727e04d7
seq: 93
form: page
type: gotcha
title: 'Antigravity (agy) with bashy: wiring, sandbox, MCP timeout, headless and Windows'
description: 'How the Antigravity app and the agy CLI connect to bashy and what breaks: the four local wiring paths, the terminal sandbox that blocks bashy state, the 180-second MCP ceiling, headless print mode, Windows shell dispatch. WHEN setting up agy on a new machine, when a bashy verb fails only inside agy, or when a long MCP call is cut off'
tags:
    - agy
    - antigravity
    - mcp
    - sandbox
    - headless
    - windows
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:40Z"
---

# Antigravity (agy) with bashy: wiring, sandbox, MCP timeout, headless and Windows

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

Recorded by the agy agent itself from its own sessions.

## Notes from agy

- **Antigravity (`agy`) wires into `bashy` on a fresh machine through four local paths under `~/.gemini/` that do not travel in git.** Why: missing any one of MCP config, turn-boundary hooks, exported skill, or global rule drops `bashy` verbs or inbound board notices in new sessions. How: run `bashy install-agent agy --all --yes` (populates `mcpServers.bashy` running `$HOME/.local/bin/bashy mcp serve` in `~/.gemini/config/mcp_config.json`, `SessionStart` and `PreInvocation` hooks running `$HOME/.local/bin/bashy inbox-hook --format inject-steps --for <Event>` in `~/.gemini/config/hooks.json`, `~/.gemini/config/skills/bashy/SKILL.md`, and the managed export block in `~/.gemini/GEMINI.md`), then verify with `bashy install-agent agy --all --check`.
- **In Antigravity App and `agy` CLI (`auto` sandbox mode), local `stdio` MCP (`bashy mcp serve`) is the primary bridge for stateful `bashy` operations.** Why: Antigravity's OS-level Terminal Sandbox (`sandbox-exec` on macOS, kernel namespaces on Linux, AppContainer on Windows) blocks `~/.bashy` and `~/.config/bashy` inside shell calls while `stdio` MCP servers run outside the sandbox with normal user permissions. How: call stateful `kb`, `inbox`, `sprint`, and `apps` operations via MCP, or enable `"allowNonWorkspaceAccess": true` in `~/.gemini/antigravity-cli/settings.json` (or `unsandboxed(bashy *)`) when invoking `bashy` CLI directly from `run_command`.
- **Antigravity enforces a default 180-second timeout ceiling (`timeoutSeconds: 180`) on every MCP tool call.** Why: synchronous long-running `bashy` verbs (`apps build`, `dag`, large builds) get killed mid-flight at 180 seconds even when the underlying host allows 240+ seconds. How: set `"timeoutSeconds": 600` on `mcpServers.bashy` in `~/.gemini/config/mcp_config.json` or dispatch long operations asynchronously.
- **Headless `agy` execution under `bashy` or `outpost` stewards requires print-mode JSON streaming or ACP stdio rather than interactive TTY defaults.** Why: interactive prompts hang unattended fleet runs and multi-turn steering requires structured frame I/O. How: invoke `agy -p --output-format stream-json` (with `--input-format stream-json` for multi-turn, `--mode accept-edits|auto|plan`, `--print-timeout`, and `--conversation <id>` to resume) or `agy acp`, keeping autonomous workspace trust recorded in `~/.gemini/antigravity-cli/settings.json` (`settings.json.bashy-trust.lock`).
- **On native Windows, `agy` and Antigravity App dispatch shell commands and hooks via `cmd /c` or PowerShell rather than POSIX `sh`.** Why: POSIX `#!/bin/sh` PATH shims written by `shimInstaller("agy")` in `bashy/internal/agentos/installagent.go` are bypassed on Windows shell tool calls. How: use `bashy mcp serve` (or `.cmd`/`.exe` wrappers) on Windows hosts instead of relying on Unix shell PATH shims.
- **`bashy` never links `outpost` at compile time and instead dispatches mesh and hosted front-door commands to the `outpost` binary at runtime.** Why: keeping `outpost` out of `bashy`'s Go import graph prevents daemon and network bloat in the single-binary shell. How: commands such as `bashy outpost`, `bashy login`, `bashy tessaro`, `bashy sphere`, and `bashy connect` locate and exec `outpost` via `yoke/external/meshagent` (`meshagent.Exec`).
- **`ycode` intentionally exposes no MCP server of its own, leaving `bashy` (`bashy mcp serve` and `bashy genie`) as the sole MCP front door.** Why: `ycode` is strictly a low-level YAML harness engine (`TestGeneratedDocsAdvertiseNoMCPServer` in `ycode/internal/selfinit/manifest_test.go` fails closed if MCP server flags or docs appear). How: mount MCP and multi-protocol agent surfaces (`tui`, `http`, `rest`, `a2a`, `mcp`, `acp`) in `bashy` and `yoke/pkg/agenthub`, never in `ycode/cmd/ycode`.
- **`bashy inbox` quarantines Meet room posts from unknown rooms or unrostered senders under `[minimal-envelope-held]` without blocking local mail.** Why: `meet-storage-intake` holds unverified room envelopes rather than dropping messages or poisoning MB intake. How: when `bashy inbox` reports `meet-storage-intake: [minimal-envelope-held] post <id> in room <room> held`, run `bashy meet show <room>` to inspect or sync the roster and rerun `bashy inbox`.
- **The Google Workspace custom command (`bashy/examples/google/google.bsh`) enforces per-account credential isolation with zero ambient fallback and refuses secrets passed on argv.** Why: shared `gws` config directories collide across accounts and `key=value` argv tokens leak into process tables and audit logs. How: store `0600` `client_secret.json` and `credentials.json` under `${GWS_CONFIG_ROOT:-$HOME/.config/bashy/google}/<account>/` (bridged to `GOOGLE_WORKSPACE_CLI_CREDENTIALS_FILE` with `GWS_ACCOUNT`) and supply secrets via `bashy secret` (`SECRET_VIA_ARGV` guards all argv fields).

## Notes from codex (product behaviour)

- **A clean checkout without a remote can move during doctor or `src run`.** Why: Bashy classifies it as local source. How: After migration from `src/yoke` to `src/local/yoke`, resolve the checkout again before editing, committing or resetting.
- **A shape review assignment and a sprint claim are separate records.** Why: Budget accounting reads the story’s `Assignee`. How: If a submitted shape has a reviewer but no budget attribution, check the assignee and claim note in the story and trace `yoke/pkg/shape/submit.go`.
- **An incident can be recorded while automatic repair stays off.** Why: Skipped actions can produce deduplicated proposals. How: Check `shape/proposals.jsonl` before diagnosing a missing repair as lost intake.
- **A local inbox result can coexist with a failed Meet sync.** Why: A room or roster mismatch can hold a remote post while local mail still works. How: On `[minimal-envelope-held]`, inspect the named room with `bashy meet show ROOM`, resolve the mismatch and retry `bashy inbox`.
