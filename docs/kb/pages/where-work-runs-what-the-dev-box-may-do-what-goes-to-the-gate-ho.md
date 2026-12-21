---
id: 01a2933c-55e1-78ba-8fd0-f11f14ea51da
seq: 51
form: page
type: decision
title: 'Where work runs: a dev box with limited resources, what goes to the gate host, and the Windows rules'
description: 'The venue rules by host role: a dev box with limited resources (the first dev box) edited and ran targeted unit tests only, everything heavy runs in the official build image on the gate host, Windows work is native first; WHEN you are about to build, test, start a container or VM, launch Chrome, open pages in a loop, update a test host, or plan cross-OS work.'
tags:
    - venue
    - dev-box
    - gate-host
    - windows
    - containers
    - testing
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:34Z"
---

# Where work runs

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## A dev box with limited resources: edit, compile, targeted unit tests, conduct

These limits were the first dev box's, set because of its limited
resources (owner, 2026-12-21); they are not a general bashy rule. On a
machine with room, run package-wide tests there when that is the faster
proof. The Chrome and foreign-conformance rules below are about other
things and still hold.

Allowed (owner, clarified 2026-12-17: "compile and unit is ok, just not spin up vm/podman"):

- `go build`, `go vet`, and unit tests of the packages a change touches (`go test -run X` on one package).
- Editing and conducting.

Never on the dev box (owner, 2026-12-09 and 2026-12-10):

- A VM, podman, `bashy oci`, `bashy sandbox`, any container or scanner image.
- An ollama workload, govulncheck.
- A full `go test ./...` suite, a release build, a cross-compile for release.
- Any test that launches Chrome.
- A loop that opens pages or creates apps.

Why: the first dev box crashed under such loads (memory, swap, disk at 96 to 99 percent) and every agent session on it died. On such a machine, say the rule in every worker brief.

A stricter earlier ruling (owner, 2026-11-22) sent even a 50 s `bashy dag build-bashy` to the gate host, because each host keeps one shared Go module and build cache. When unsure, build on the gate host.

Supporting facts:

- The full `internal/agentos` package test exceeds 10 minutes on the dev box. Run `-run` subsets locally and the full package on the gate host. Run the FULL changed package, not a filter, before merging.
- A `go test` exit 75 in agentos on the dev box is the 2 GiB free-disk floor, not a code failure. Clear the Go build cache (see the disk hygiene page).
- A full dev-box disk shows as a transient outpost "[build failed]".

## Chrome and page-opening loops

- Tests that launch Chrome (pdf, export, browser, headless; for example `bashy/examples/desk`) pop the OS keychain dialog at the person on each launch. Run them on the gate host in the official image.
- If a dialog storm starts, kill every `Google Chrome --headless` process and the parent `*.test`. Never kill the person's Chrome or the bashy browser hub on port 9222.
- Never run a loop that creates apps or opens pages without a no-op `open` and `xdg-open` first on PATH and `BROWSER=/usr/bin/true`. A build may call the system `open` directly and fill the person's browser with tabs.

## The gate host: everything heavy, in the official image

- All suites, gates and builds run only in the official build image, derived from `bashy-base:ubuntu24.04`, started through `bashy oci` on the always-on gate host. Never in a bare host shell, and never in a WSL distro with whatever happens to be installed (operator, 2026-11-17). Ad-hoc venues produced load-only and cgo failures, and two of them were wrongly "fixed" in product code.
- Before diagnosing any red test, confirm it ran in the official image. If not, rerun it there. A failure that shows only off-image goes in the venue table of `docs/release-failure-ledger.md` and is fixed in the venue.
- Heavy work means: full suites, dag legs, `dag dist`, the release gate receipt, shaping smoke, dispatch e2e, worker build and verify. Windows native runs on that host too; macOS runs on its QA host.
- Any container uses the bashy base image (`bashy-base:ubuntu24.04`, `docs/bashy-oci-base.md`). Never Alpine or another stock image, and do not name test fixtures "Alpine" (owner, 2026-12-03).
- Gates run the "loom plus bashy sandbox" way: loom native on the gate host, builds in `bashy oci`, gate images built from our own sources. A missing oci or sandbox feature is added to bashy, not worked around (operator, 2026-11-12).
- Never use `make` or Makefiles to build, test or gate bashy repositories. Use `bashy dag <target>` from `dag.md`. A missing dag target is the gap to fix, and docs that still say `make ...` are stale (operator, 2026-11-17).

## Using the gate host

- Run `bashy claim list`, then queue with `bashy claim host:NAME --wait` before any job. A private claim name does not queue against it. Tell the lane owner when the job finishes.
- When the gate host is held for a release, use the second build host.
- Batch remote probes into one call.
- Cross-compile there (pure Go: `GOOS`, `GOARCH`, `CGO_ENABLED=0`) and copy only the outputs back.
- Reach hosts peer-direct. Never relay data through the hub.
- Keep the Go module and build caches on the gate host permanent and warm. Move sources there as LAN git bundles, not fresh clones. Check free disk before and after big runs; an unbounded telemetry bug once filled the disk.
- If the gate host is unreachable, that is a P0 (operator, 2026-11-17): stop, investigate and restore it before continuing. Try plain LAN ssh before declaring it down.
- GPU safety on a shared test host: no VAE decode or diffusion render above the size already proven there without explicit operator approval. Never retry or probe a GPU after a driver timeout. A follow-up probe once rebooted the host and stopped every VM and live service on it.

## Hosted CI

- Build, test and validate on the self-hosted fleet. GitHub Actions runs only the binary release build, triggered by tag or dispatch.
- Push-triggered validation workflows are disabled. `gh workflow enable <name> -R <repo>` would restore one; do not re-enable or dispatch them for validation.

## Updating a test host

- Push to main and build on the host from GitHub. Never copy a binary (owner, 2026-12-06).
- On the host: `bashy src upgrade bashy <sha>`. Update outpost first, then bashy. Record what was there before.
- Never swap the running bashy binary from a session that runs in it. Stage the new build beside it and install through `tools/installbashy` (atomic rename), or have it moved from another terminal.

## Windows

- On a Windows host use native `bashy.exe`, `.bsh` custom commands (powershell fence), winget, uv-pinned Python and Windows builds first. WSL only with a recorded reason in the evidence (operator, 2026-11-13). WSL caps memory and hides Windows parity bugs. Never write "work in the WSL distro" as a default venue note. kb page: `windows-native-first-wsl-only-with-a-recorded-reason`.
- For cross-OS parity work, put a Windows run in the FIRST story's acceptance. One sprint lost about 3 hours to Windows rework found only at the end, and one Windows leg alone found two product defects (git taken from PATH; path length).
- At sprint start, cross-compile current main with `GOWORK=off GOOS=windows go build ./cmd/bashy` (about 40 s). Stage it on the Windows host under the user profile with an isolated `BASHY_HOME`.
- Check the Bash# tour before blaming core.
- Gates and crossvet cover windows, linux and darwin only. Close aix and solaris build failures as won't do unless a POSIX requirement names the platform.

## Fleet issues

- Fix fleet issues in a repeatable e2e mirror with fictitious accounts (`@example.test`), never on production. No real emails, host names, satellite or cloud names in tests (owner, 2026-11-14).
- The registered command is `bashy e2e-fleet provision|run|hold|links|stop|destroy`. Destroy the throwaway venue with `destroy --yes` when done.
