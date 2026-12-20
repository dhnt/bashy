---
id: 01a2933c-530f-7061-855e-4b854fcf06f5
seq: 46
form: page
type: gotcha
title: 'Pin sync traps: Go proxy lag, go work sync, half-bumps, and vendor CLI and toolchain pins'
description: 'Traps around pin bumps that the cascade recipe does not cover: public proxy lag after a push, `go work sync` at the root, silent half-bumps in scripts, confirming a push before pinning, and how the managed vendor CLIs, the reviewed Go toolchain and the dhnt sentences file are pinned; WHEN `sum.golang.org` returns 404, a pin script "succeeds" with a partial bump, the umbrella points at a commit on no remote, or you update a managed agent CLI or the Go version.'
tags:
    - pins
    - go-proxy
    - go-work
    - vendor-cli
    - toolchain
    - umbrella
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:33Z"
---

# Pin sync traps

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## The public proxy lags behind a fresh push

- Right after you push a producer, the public Go proxy and sum database may not know its nested-module versions for 10 to 40 minutes. `sum.golang.org` answers 404 and the bump stops half way.
- Either run `GOPROXY=direct bashy mod sync`, or hold the consumer push until every pinned module answers 200.

## A pin-bump script must fail closed

Each of these produced a silent half-bump:

- `grep -v` returning exit 1 under `set -e`.
- BSD `sed` syntax on macOS.
- A sum-database timeout in the middle of the loop.

Check the result with `bashy mod drift` and the pin tests, never by the script's exit status alone.

## Confirm the push before pinning

- After every push in a producer-then-consumer landing, compare the two and pin only on equality:

```bash
git ls-remote origin <branch>
git rev-parse HEAD
```

- A chained `git merge-base --is-ancestor origin/main HEAD && git push` skips the push silently when the test fails. The umbrella is then pinned to a commit that exists on no remote, and every fresh clone breaks.
- Print an explicit "not pushed" branch in the script.
- Fetch again right before each push. Other sprints land pins at the same time.

## Never run `go work sync` at the superproject root

- It rewrites `go.mod` and `go.sum` in every workspace member, nested `yoke/external/*/src` included, and replaces each member's standalone pins.
- Verify a workspace build per module with `go build -o /dev/null ./cmd/X` instead.
- If it ran: `git checkout -- go.mod go.sum` in each member, delete the new untracked `go.sum` files, and check `git status` for lowercase `m` entries (modified content inside a submodule).

## Umbrella gitlinks

- Set a gitlink without touching the submodule checkout: `git update-index --cacheinfo 160000,<sha>,<path>`.
- Commit that bump WITHOUT a pathspec. `git commit -- bashy yoke` re-reads each submodule's checked-out HEAD, so it commits nothing or fails when the checkout sits elsewhere. Check `git diff --cached --name-only` first, because a commit without a pathspec takes everything staged.
- The safe route is a temporary worktree or plain clone at `origin/main`: `update-index --cacheinfo`, plain `git commit`, push. Then run `git update-ref refs/heads/main <new> <old>` in the shared checkout.
- If the shared submodule checkouts are clean on their default branch, run `git merge --ff-only <pin>` in them, so `sprint end` does not count them as uncommitted.
- The umbrella `commit-msg` hook wants story trailers or an `Adhoc:` line. A sync commit for a sprint whose stories live in another repository uses `Adhoc:`.
- Weave workers take bashy at the umbrella pin, not at bashy main. A fix on a submodule's main is invisible to the next worker until it is pinned. After landing: take a claim, bump the umbrella pin, push, announce.

## bashsharp needs the workspace

- Run the bashsharp suite as `cd bashsharp && go test ./...`, with the workspace.
- With `GOWORK=off` about sixty tests fail for lack of `bash/cmd/bash`. That is a venue result, not a product defect.

## No combined workspace for yoke, bashy and outpost

- Their fork replaces conflict, so there is no combined `go.work` for a gate lane.
- Test each with `GOWORK=off` and a temporary `go mod edit -replace github.com/qiangli/yoke=../yoke`.

## Re-pinning a managed vendor CLI

- Claude CLI: edit `yoke/pkg/fleet/baseline/tools/claude.yaml`. Set `cli.managed.version` and the five digests from the vendor's `<version>/manifest.json`. `latest` and `stable` name the vendor's channels.
- Codex CLI: edit `tools/codex.yaml` in the same directory. Digests come from `rust-v<version>/codex-package_SHA256SUMS`.
- agy: bump `yoke/pkg/fleet/baseline/tools/agy.yaml` and the nested adapter module. The per-platform version, url and sha512 come from the vendor's auto-updater manifests (`<os>_<arch>.json`).
- Why re-pin: a vendor's default model can be rejected by an older pinned binary.
- After the edit:
  1. Re-check every environment switch named in the file's comment block with `strings` on the new binary. `DISABLE_NON_ESSENTIAL_MODEL_CALLS` stays absent.
  2. Re-hash one platform locally.
  3. On a gate host run `go test ./pkg/fleet -run 'TestBaselineManagedRecipesArePins|TestManaged|TestSeedLint'`.
  4. Update the version table in umbrella `docs/agentic-cli-support.md`.

## A Go security bump also moves the engine's reviewed toolchain pin

- The engine pins a reviewed Go toolchain for Bash# helper builds: `interp/bashpp_import.go`, constant `bashPPReviewedGoVersion`, plus six `bin/go` digests.
- Download the six archives, check them against the go.dev/dl JSON, then hash `bin/go` from each.

## The dhnt sentences file

- The list is additive only. A sentence keeps its number; withdraw a sentence, never renumber. Agents of different vendors need the same sentence to mean the same thing.
- The official file is `sentences.md` in the `dhnt/dhnt` language repository, branch `master`.
- After any change:
  1. Bump its version.
  2. Copy it byte-identical to bashy `cmd/bashy/testdata/dhnt-sentences.md`.
  3. Set `dhntSentencesPinnedVersion` in `cmd/bashy/dhnt_sentences_test.go`.
  4. Add fixtures.
  5. Update the version in the kb page `dhnt-sentences-the-fixed-commands-agents-say`.
  6. Gate: `go test ./cmd/bashy -run TestDhntSentencesRun` (about 45 s).

## Cache probes and the core module

- The minimal core is the nested module `github.com/qiangli/yoke/pkg/core`, guarded by `TestCoreModuleWithinBashSharpGraph`. Core may import only the standard library, the Bash# module graph and `gopkg.in/yaml.v3`, so non-essential pin bumps never rebuild core.
- A cache probe that checks this must UPGRADE a module. A downgrade silently shows 0 compiles.
