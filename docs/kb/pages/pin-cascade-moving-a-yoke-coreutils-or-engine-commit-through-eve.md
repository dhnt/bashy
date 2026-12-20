---
id: 01a2933c-3b85-707d-b855-87314457f33e
seq: 45
form: page
type: runbook
title: 'Pin cascade: moving a yoke, coreutils or engine commit through every consumer'
description: The full list of files and tests that move when a producer module (yoke, coreutils, the engine, ycode, outpost) is bumped in its consumers, in the order that works; WHEN you bump a go.mod pin in bashy, outpost, ycode or bashsharp, when TestSiblingPinsAgree or TestSrcPinsMatchLinkedModules fails, when `bashy mod drift` shows stale rows, or before a freeze.
tags:
    - pins
    - go-mod
    - yoke
    - bashy
    - cascade
    - drift
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:27Z"
---

# Pin cascade: moving a producer through every consumer

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

bashy is developed as a standalone module in the umbrella's `bashy/` directory. It consumes its siblings through `go.mod` pins. `go.mod` plus `go.sum` is the identity of a candidate, and the root `go.work` hides drift, so every gate and evidence run uses `GOWORK=off`. A stale pin is invisible in a workspace build and is exactly what a `GOWORK=off` release build compiles.

## When to bump

- Bump bashy's yoke pins and the umbrella gitlinks after every merge batch, about every 1 to 3 stories. A large pin jump is hard to bisect and blocks `sprint end`.
- Batch producer fixes before the last sync. Any commit to a sibling, even an empty one, makes its consumers stale again.
- Bump pins forward only. A pin commit once moved a module backward.
- Never bump replace-target forks as part of a cascade.
- No freeze, tag or cut until `bashy mod drift` has no stale row and every umbrella gitlink is at its repository head.

## Order

1. Push each producer first. `bashy mod sync` compares against the LOCAL sibling checkout HEAD and refuses a sibling with uncommitted `go.mod` or `go.sum`. Fast-forward the sibling checkouts to origin before syncing.
2. Cascade order that worked: coreutils, yoke, then ycode, outpost and bashsharp, then bashy last. bashy pins all of them.
3. Run `bashy mod sync bashy`, then do the hand steps below.
4. Finish with `bashy mod drift` at 0 stale. `bashy mod drift` needs the umbrella `go.work`, so do not set `GOWORK=off` for that command.
5. Bump the umbrella gitlinks after the consumer pushes.

## What a yoke bump in bashy must touch

`bashy mod sync` covers only the modules in `go.work`. Everything below is done by hand.

- Root `go.mod` and `go.sum`.
- The nested yoke modules: `external/otel`, `pkg/llmgw`, `pkg/oci`, `pkg/provider`. A struct change in a nested module breaks the standalone build without the second pin. otel resolves only with the explicit pseudo-version, not `@hash`.
- bashy's nested modules: `yoke`, `custom`, `optional`, `toolchain`, `tools/releaseeligibility`, `tools/verifyhost`, `examples/desk`, `examples/local-knowledge/kb-ui`. `bashy mod drift` does not scan them. The chat adapter is built from `bashy/yoke/go.mod`.
- `srcModulePins` in `internal/agentos/src_mount.go`: full 40-character commits for yoke, coreutils, the engine and the File Browser fork, in the same commit as the `go.mod` change. Otherwise `bashy src show` and `bashy src fetch` fail with "pin is out of sync with the linked module version".
- The File Browser replace, in BOTH yoke and bashy: `github.com/gtsteffaniak/filebrowser/backend => github.com/qiangli/filebrowser-quantum/backend <pseudo>`. Cross-module replaces do not propagate. yoke `pkg/webconsole` embeds the fork (branch `fbembed`).
- ycode's yoke and coreutils pins. They must be at least bashy's (the bashy and ycode cycle); `TestSiblingPinsAgree` fails otherwise.
- bashy's ycode pin and the genie replace line (root plus the `yoke`, `optional`, `custom` and `toolchain` modules).
- bashy's outpost `tool` pin in `go.mod`.
- The skill help goldens: `testdata/skillhelp/*.classic` may need regenerating with `BASHY_UPDATE_SKILL_GOLDEN=1`.
- The embedded adapters: run `go generate` in `internal/agentos/adapterembed`, then `TestEmbeddedAdaptersMatchSourceTree`.

A release candidate was once unpromotable because the outpost tool pin, the nested yoke modules and the engine pin were stale. Whoever moves yoke propagates the full round: bashsharp, outpost, ycode, then bashy.

## The genie line

In bashy's `go.mod` the line must keep this shape:

```
replace github.com/qiangli/ycode/examples/genie v0.0.0 => ... v0.0.0-<same timestamp-revision as the ycode pin>
```

`bashy mod sync` drops the `v0.0.0` on the left side, and `TestSiblingPinsAgree` then fails. Restore it by hand.

## outpost and ycode after a yoke cascade

1. Replace the old yoke pseudo-version with the new one across every `go.mod` in outpost and ycode. This covers sub-module pins under `external/*` and the `pkg/oci` replaces. `mod sync` leaves them at the old version.
2. Reset `go.sum`, then run `go mod tidy`.
3. Never run `-mod=mod go list`. It bloats `go.sum`.
4. If `GOWORK=off go mod tidy` fails with a zero-version `yoke/pkg/*` module or the File Browser revision, the consumer lost one of yoke's local or fork replaces. Go ignores replaces declared in dependencies. Add the replace line to the consumer.

## A frozen candidate and the bashy and ycode cycle

- For a frozen candidate, make a pins-only ycode commit at bashy's exact versions, not at heads. Then bump bashy's ycode pin and the genie replace.
- Add only the root `go.sum` lines: `go get github.com/qiangli/bashy/internal/agentos`.
- Never run `go list -m all` in the nested modules.
- The freeze cascade must include ycode's bashsharp pin and bashy's `custom/`, `optional/` and other nested modules.
- ycode imports nothing from bashy. The runner lives at ycode `pkg/harnessrunner`, and bashy sets `harnessrunner.SessionWireExec` and `harnessrunner.SessionPreamble` in `cmd/bashy/ycode_host.go`. If `bashy mod drift` reports a cycle again, something re-imported bashy.

## Checks before pushing the consumer

Run these with `GOWORK=off`, with the Go 1.27.4 toolchain first on PATH:

```bash
GOWORK=off go test -run TestSrcPins ./internal/agentos/      # about 20 s
GOWORK=off go test .                                         # TestSiblingPinsAgree, in the bashy root
GOWORK=off go test ./internal/agentos                        # TestReleaseSbom*, TestSrcPinsMatchLinkedModules
go build -o /dev/null ./cmd/bashy
```

- Run the import-ratchet test with the src-pin test after a yoke bump.
- A yoke pin bump drags yoke's own `go.mod` delta (for example the `go` directive) into the consumer. That churn is expected; do not revert it.

## Never merge a consumer ahead of its producer pin

- A consumer commit that needs a new producer API lands with the pin move in the same landing. The workspace hides the gap, and `GOWORK=off` builds of main then break for everyone.
- Before pushing a consumer commit, run a targeted `GOWORK=off go build` or `go test` of the touched package.

## Build commands that mislead

- The build check in a bashy checkout is `go build -o /dev/null ./cmd/bashy`. A `bashy` bootstrap file sits at the repository root, and a plain `go build` collides with it.
- `go build ./...` in a single-main module writes a binary into the tree. Use `-o /dev/null`.
- `bashy dag build`, not `go build ./cmd/bashy`, is the build that proves a release builds.
- A bashy built with `GOWORK=off` lacks live-sibling verbs. Build with the umbrella `go.work` when testing unreleased yoke commands, into a private binary in scratch. Do not share `bin/bashy`: another session that rebuilds it standalone removes the verbs.
- Always run `GOWORK=off go build ./...` in bashy when merging examples.
