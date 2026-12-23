# Sprint 969: vendor features as registered commands

Status: filed in the backlog on 2026-12-23 at the owner's request. Not started;
filing does not authorize starting it. Hosts by role.

## Goal

An agent can add a vendor tool's feature (a slash command, a connector, a media
feature) to bashy as a data record, with no Go change and no yoke release, and
the record runs through the managed launcher. Teach the rod, do not hand out
fish: the owner chose the `bashy commands add` registration route.

## What exists (search done 2026-12-23)

Sprints 324, 626 and 681 built most of this. Do not rebuild it.

| Need | Exists |
|---|---|
| Config | `commands:` block in yoke `pkg/fleet/baseline/tools/<tool>.yaml` |
| Run | `bashy tool cmd run TOOL:NAME` (print, tui, http; async; confirmation) |
| Common words | service door: `plan image draw pdf video email drive`, and `search` |
| Other doors | MCP, llm API `slash=`, circle offers, the Bash# `tool` fence |
| Registration | `bashy commands add` with `provides`, `route`, `effects`, `args`; `search-claude` is a precedent |

A local tool overlay replaces the whole `commands:` list, so it cannot add one
command. That is why registration is the extension point.

## Classification

| Class | Examples | Exposed as |
|---|---|---|
| Service | plan, review, search, image, video, transcribe | common word and a `provides:` role |
| Account connector | mail, drive, calendar | dotted role; read is separate from send |
| Session control | clear, compact, resume, status | stays `tui`, never a service |
| Vendor cloud agent | `claude ultrareview`, `codex exec --cloud` | role with `spend`, needs `--yes` |
| Vendor-only UI | theme, login, vim | not exposed |

Only a feature measured headless is registered. Codex 0.177.4 lists in-app
voice but no headless transcription command, so transcription stays with
`muse:transcribe` and the local `transcribe-whisperx`.

## Gaps (read in the code unless stated)

- G1. `search-claude.bsh` runs `claude -p` directly, so it does not use
  `toolcmd.Run` and its managed version, budget and launch guard.
- G2. `--help` on the service verbs is passed to the vendor CLI (observed).
  Owned by `a362ef47982a` (Sprint 965) and `21d01208d7ad`; not duplicated here.
- G3. The managed Claude launch sets `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1`.
  The tool file's own note says that keeps account connectors from loading while
  the run still reports success. NOT reproduced yet.
- G4. The tags `svg-drawing` and `pdf-reading` do not resolve in
  `capability.ParseCapability`, so `--capability draw` and `pdf` miss them.
- G5. The `tool` fence rejects a whole tool when one command declares no
  effects; `claude:plan`, `codex:review`, `agy:video` and the session commands
  declare none.

## Stories

| # | Story | Pri | Pts | Needs | Work |
|---|---|---|---|---|---|
| 1 | `78d9573b7383` the `tool:` field on a registered command | p1 | 5 | | yoke `pkg/core/fleet`, `pkg/fleet`, `pkg/toolcmd`; bashy `internal/agentos` |
| 2 | `6a26e8b6f440` tags, effects, and an honest missing connector | p1 | 5 | | yoke `pkg/fleet/baseline/tools`, `pkg/toolcmd` |
| 3 | `44f36fd0b393` skill-script `vendor-features` | p2 | 5 | 1 | bashy `examples/vendor-features` |
| 4 | `974b33f2e8ed` three records prove the route | p2 | 5 | 1, 2, 3, `a362ef47982a` | bashy `examples/defaults`, `examples/service-door` |

Order: 1 and 2 in parallel, then 3, then 4. `a362ef47982a` must land before 4.

The record, once story 1 is in:

```yaml
name: claude-calendar
kind: command
synopsis: Read calendar events through the Claude account connector
tool: claude
exec: [claude, -p, --permission-mode, dontAsk, --allowedTools, "<read tools>", --output-format, json, "{args}"]
provides: [calendar.read]
route: vendor
effects: [read, net, remote]
```

## Owner decision, answered 2026-12-23: yes, per command

If story 2 confirms G3, named read-only Claude connector commands may run
without `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC`. Every other Claude run keeps
it, and the tool-wide default in `claude.yaml` does not change.

- Declared per command, as data: `unset_env: [CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC]`
  on the command. No per-call option, so no caller can loosen privacy ad hoc.
- Guarded: `unset_env` accepts only this one name. Telemetry, error-report,
  feature-flag and auto-update switches cannot be removed by a command.
- Story 2 records which extra connections the pinned Claude makes in such a run.
  If any is third-party tracking, the switch stays on, the connectors report
  `unavailable`, and the question returns to the owner.
- Claude 2.1.355 `--help` lists no flag for this switch. bashy builds the
  environment of each child process, so none is needed.

## Not in scope

- Moving the seeded YAML commands to records (a mass change with no gain).
- Sending mail, sharing files, writing calendar events.
- Reaching another person's tools through a circle, and the words schedule,
  memory and secrets: they stay in `f146abe89f41`.
- Direct vendor API calls or reuse of vendor sign-in tokens.

## Prior art

Inside: the table above. Outside: MCP tools and the vendors' own plugin and
skill systems; bashy already exports skills and serves MCP to them. Known
pitfall: caller text that becomes a vendor flag (Sprint 626 F1), so text stays
one operand. Nothing is copied from outside. No wider outside survey was made;
the story 1 worker adds one if the design changes.

## Checks

- yoke: `go test ./pkg/fleet/... ./pkg/toolcmd/... ./pkg/capability/... ./pkg/providerselector/...`
- bashy: `go test ./internal/agentos/...` and the `defaults`, `service-door` and
  `vendor-features` examples, with fake vendor binaries.
- The agent-identity judge, because story 1 changes the front door's dispatch.
- One read-only live run per story 4 record. `agy-image` needs the owner's go
  first if it uses paid credits.
- Overlap: `85dbf0335b15` (Sprint 967) edits the same yoke seed test. Start from
  heads that include it.

Added at handoff and written on the stories (S1a to S1d, S2a, S2b, S4a, S4b):
checks run again at run time; managed binary only; no environment change except the
one name; no door skips confirmation; `unset_env` never with send, write or spend;
probe records carry no personal content; paid images wait for the owner.

Rollback: `bashy commands rm NAME` per record; story 1 is one additive field.
