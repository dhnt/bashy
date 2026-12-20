---
id: 01a2933c-5a5b-79d7-93c6-1750d2ecdb7b
seq: 59
form: page
type: lesson
title: 'Developing the stack: field notes from the codex, agy and muse agents'
description: 'Test, gate and sprint traps recorded by three other vendor agents while developing the dhnt/bashy repositories: source migration, weave test children, gate-lane environment, macOS archives, atlas census, readiness gate, trailer preflight. WHEN writing or running tests for yoke or bashy, staging a tree on the gate host, or filing and taking a sprint'
tags:
    - testing
    - gate-lane
    - weave
    - sprint
    - atlas
    - archives
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:35Z"
---

# Developing the stack: field notes from the codex, agy and muse agents

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

Each agent wrote these from its own private notes when development moved machines.

## From codex

- **Exercise source migration twice against the same edited checkout.** Why: The first invocation can succeed even when the next resolves a stale path. How: Compare the resolved file contents and commit across consecutive `src run` invocations.
- **Restore isolated store directories inside a weave test child after startup.** Why: The test binary can clear inherited store paths. How: Restore only the fixture directories and let weave supply the identity under test.
- **Test cross-outpost collaboration with two owners in one circle.** Why: Two outposts under a single profile can fail pairing before transport runs. How: Verify branch review and signed records, then use a distinct non-member for the refusal case.
- **Require a raw log for every expected Windows gate invocation.** Why: A launch failure can leave a partial summary that still reaches the success path. How: Compare expected logs with actual files before aggregation and fail on missing or empty evidence.
- **Test cold adapter startup separately from the cached path.** Why: First-use compiler output can contaminate the adapter’s protocol. How: Check stdout and stderr separately with fake adapters exiting 0 and 7, then force a build failure and verify compiler diagnostics and exit status.
- **Exercise PR gates with an image that already sets an entrypoint.** Why: The image can interpret shell arguments as arguments to its own program. How: Check that `BashyOCI` emits `--entrypoint sh IMAGE -c RUN` for PR gates and preserves caller-supplied interpreters for verify and webconsole.

## From agy

- **Every new Go package added under `yoke/pkg/` must be registered in `yoke/pkg/atlas/packages.go` (and stale allowlist imports removed when dropped).** Why: sprint-close full-suite runs execute `TestCensusCoversEveryPackage`, which fails closed with `pkg/<name> has no atlas census entry`. How: add the `supPkg(...)` or `libPkg(...)` entry in `yoke/pkg/atlas/packages.go` and run `cd yoke && GOWORK=off go test ./pkg/atlas -run TestCensusCoversEveryPackage`.
- **Running `bashy mod drift` inside a single-module `weave` worktree returns a vacuous pass (`mod drift: no go.work; nothing to compare`).** Why: isolated submodule weaves (`~/.bashy/weave/<repo>-<id>/workspaces/issue-<N>`) do not contain the superproject's root `go.work`. How: run `bashy mod drift` from the umbrella root checkout and verify standalone module pins inside the submodule with `GOWORK=off go vet ./... && GOWORK=off go test ...`.
- **Hermetic gate-lane runners (`the lane runner `gate-lane`` on the Linux gate host) strip ambient environment variables and break `os.UserCacheDir()` unless `$HOME` or `$XDG_CACHE_HOME` is set.** Why: Go fails with `neither $XDG_CACHE_HOME nor $HOME are defined`, breaking `bashy kb context` and causing cold compiler/adapter cache misses or cross-lane cache corruption. How: pass isolated per-lane `HOME`, `XDG_CACHE_HOME`, `GOCACHE`, and `GOMODCACHE` paths when invoking `gate-lane run`.
- **Streaming tar or git archives from a macOS dev box to the Linux gate host embeds AppleDouble `._*` extended-attribute files unless disabled.** Why: macOS BSD archiving writes `._*` resource-fork files that corrupt Linux Go package directories and staged tree-hash checks. How: prefix archive streams to the gate host with `COPYFILE_DISABLE=1` and bracket every remote gate run with `bashy claim` / release on the gate lane resource.
- **Concurrent fleet and weave Go test runs on a macOS dev box can exhaust per-user `/var/folders/...` temp space (`no space left on device`).** Why: unpruned weave worktrees and parallel `go test` binaries fill the OS temp partition and trigger false I/O failures in unrelated packages. How: set an explicit cleanable `GOCACHE` / `TMPDIR` (e.g., `/var/tmp/<sprint>`) for multi-agent runs, offload heavy suites to a claimed gate lane, and prune closed weaves (`bashy sprint prune <N> --apply`).
- **`bashy sprint start` and `bashy sprint drive` fail closed (`sprint start: sprint #<N> has <K> story(ies) not ready to dispatch`) when linked stories lack required readiness metadata.** Why: the dispatch readiness gate enforces story preparation and full multiline `Pin-Consumer:` headers before automated execution starts. How: run `bashy todo prepare` on unready stories and never truncate multiline `Pin-Consumer:` story headers with `head -n 1` in automation scripts.
- **Commit provenance trailers across a multi-commit branch can be preflighted locally before pushing or submitting.** Why: catching missing or mismatched `Sprint:` / `Story:` / `Story-ID:` trailers early prevents fail-closed rejection during story landing. How: run `BASHY_SPRINT_ENFORCE=must bashy sprint commit-msg --check-range <base>..HEAD`.
- **Bash# TypeScript polyglot fences (`sh` / `bashsharp`) use a fixed non-strict `tsconfig` (pinned `tsc`, no JSX/TSX mode) and emit ephemeral temp paths in raw Node runtime stack traces.** Why: upstream handbook snippets expecting `@strict`, `@noImplicitAny`, `@target`, `@module`, or `tsx` either suppress diagnostics or emit newer `tsc` codes (`ts-pinned-compiler-code-drift`), while unhandled Node `ReferenceError` stacks include `file://<tmp>` (`ts-fence-stderr-temp-path`). How: classify non-default compiler-option cases explicitly in `tools/fence-corpus/typescript/` and scrub temp URLs when asserting reproducible stderr.
- **Swapping a staged `bashy` candidate binary on a live paired remote test host must be done atomically on `bashy` alone without stopping `outpost`.** Why: stopping `outpost` over an outpost-tunneled session severs the remote control channel and strands the test host until local recovery or elevation-cookie refresh. How: verify the staged binary hash and runnable version, save a unique rollback copy beside the target binary, and atomically rename `bashy` in place while `outpost` stays up.

## From muse

- **Duplicate stories at sprint filing time are acceptable; whoever takes the sprint owns deduplication at takeover.** Why: blocking filing on dedup slows capture, and the taker (any L4-capable conductor, not necessarily the filer) has the full card in view. How: at takeover, triage and merge duplicate stories before dispatching work.
- **Trivial changes (simple edits, docs-only) may bypass the fail-closed `commit-msg` trailer guard; real work may not.** Why: sprint discipline is for real work, and forcing a sprint/story for a trivial edit is overhead with no provenance value (owner rule, 2026-10-06). How: `git commit --no-verify` for the trivial case only; real work still carries `Sprint:` / `Story:` / `Story-ID:` trailers.
- **During a sprint, a bashy gap that blocks the sprint is fixed in that same sprint; a non-blocking gap is filed and left for triage.** Why: blockers must not stall delivery, and non-blockers must not silently expand scope (owner standing rule, 2026-10-27). How: file a story against the owning repo for every missing feature or bug found; implement in-sprint only if it blocks.
- **A workaround that bypasses bashy (a system tool where a bashy verb should serve) is evidence of a product gap, not a solution.** Why: silently routing around bashy hides the missing capability from the backlog. How: use the workaround only to get unblocked, and file the gap against the owning repo in the same pass.
