---
id: 01a2933c-6c2f-7079-8b52-acd3dfb5b92f
seq: 91
form: page
type: gotcha
title: 'Installing and updating bashy, the adapter cache, isolated homes and containers: field notes'
description: 'Records how the update verbs differ, why the running bashy binary must never be overwritten, how first-use adapter builds depend on the source checkout and caches, how to run bashy in an isolated home or offline container without re-downloading gigabytes, a LAN install mirror, and container machine traps on macOS. WHEN bashy "won''t update" or a fix vanished, every shell call fails after a binary swap, a Go-backed verb is stale or will not build, a fresh home downloads modules for minutes, or `bashy oci machine init` fails (keywords: bashy update, self update, self install, BASHY_UPDATE_ALLOW_AGENT, src upgrade, BASHY_ADAPTER_CACHE, GOMODCACHE, BASHPP_GO, release-mirror, BASHY_RELEASE_BASE, oci machine, applehv, gvproxy)'
tags:
    - install
    - update
    - adapters
    - cache
    - containers
    - oci
    - sandbox
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:40Z"
---

# Install, update, adapter cache and containers: field notes

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The shipped pages `bashy-as-a-tool-install-update-use-diagnose-go-further`,
`what-a-bashy-install-puts-on-a-machine` and `outpost-install-check-fix-upgrade` are the
runbooks. This page adds traps.

## Which update verb does what

- `bashy self update` updates bashy only (bashy, bash, sh).
- `bashy self install` swaps outpost too. Never name `self install` as "the update
  command"; outpost versions are rolled out for compatibility with the hub.
- A first `bashy self install` sets up defaults (commands, kb). An upgrade skips them.
  `bashy-defaults merge` reconciles after an upgrade.
- `bashy self install` pairs bashy with a release-stamped outpost whose version matches
  the bashy banner. A dev outpost is refused ("paired install requires a stamped outpost
  release").
- `bashy update` builds bashy from source and installs through a temp file plus an atomic
  rename, keeping a backup `bashy.bak-<stamp>`. It then restarts services under a new
  `bashy supervisord`. The running session survives. It also restarts the browser hub;
  the extension reconnects in about 20 s.
- `bashy update` is refused from agent sessions by default; the person runs it. A logged
  override exists: `BASHY_UPDATE_ALLOW_AGENT=1 bashy update`. Run `--dry-run` first.
- `bashy update` builds from bashy's own `go.mod` pins, not from newer heads of the
  modules it depends on. A fix that is only on a dependency's main branch is absent until
  the pins move.
- After an update trust `bashy service status`, not an older outpost's
  `outpost services`. No `outpost restart` is needed.
- Update a host by syncing source and building there: `bashy src upgrade bashy <sha>`.
  Copying binaries depends on LAN reachability.

## Never overwrite the running binary

- Never overwrite, or `rm` then `cp`, the installed bashy binary from a session whose
  shell is that binary. Every later shell call fails, even `echo hi`, and the session
  cannot repair itself. macOS also kills a signed binary that was overwritten in place.
- Run a new build by absolute path (`<checkout>/bin/bashy ...`), or write it under a new
  name and let `bashy update` or the person swap it.

## "It won't update" or "the fix vanished"

1. Check which build is installed: `bashy --version` against the fix commit
   (`git merge-base --is-ancestor`), or compare the installed and tree builds with `cmp`.
2. Check `outpost --version` and its restart time. An older outpost's boot auto-roll
   (fixed in outpost a32ccbaf), or another session's release install, can silently replace
   a dev build. Update outpost first.
3. Only then debug the code.

## Go-backed verbs build from the source checkout

- Go-backed tools and adapters (for example `bashy member`, `bashy chat`) are built from
  the bashy source checkout in the per-user bashy directory (`~/.bashy/src/bashy`), not
  from the binary.
- bashy refuses that checkout when it is not the binary's commit. Uncommitted changes or a
  partial clone there leave cached adapters stale or break every Go-backed tool
  (todo f4d17319).
- Run `bashy src upgrade bashy` before testing. Delete the folder to recover. The binary
  and the examples must come from the same commit.
- After `bashy src fetch bashy` the shipped kb pages are readable from any repository.

## First use compiles

- Adapter verbs compile from source on first use in a fresh home. Recorded effects:
  `bashy chat` could not start on a fresh adapter cache (todo cbce9995), `bashy go` failed
  in a fresh home (todo 2cddf8982f90), and `bashy mb` or `bashy inbox` downloaded about
  3 GB of modules.
- For sandboxes and judges: set `BASHY_ADAPTER_CACHE` to a prebuilt cache and pass the
  host `GOMODCACHE` and `GOCACHE` into the sandbox, or prebuild the adapters into a sealed
  image.
- A cold adapter build under `BASHY_AGENTIC=1` could fork-bomb (todo 42f79daa). Warm the
  cache first with `BASHY_AGENTIC=0 bashy judge --help`.
- Never set `BASHY_ADAPTER_INPROC` in a probe or test of the front door. It skips the
  front-door hint and identity step.
- Exporting `GOOS`/`GOARCH` around `bashy dag build-bashy` breaks the first-use `dag`
  adapter (it is built for the wrong target). Pass them as dag operands.
- A plain cross build of bashy has no LLM engine. It needs
  `-tags bashy_engines,embed_runner` plus the signed runner fetched by
  `scripts/fetch-signed-runner.sh <os> <arch>`.

## Isolated homes

- Run a throwaway home as `HOME=$(mktemp -d)` with `GOMODCACHE=$(go env GOMODCACHE)` and
  `GOCACHE` set to the real caches, and remove the temp home at the end of the same
  command. An isolated home with no Go settings makes bashy download 1 to 5 GB of modules
  per run and fills the disk.
- Drop `BASHY_AGENT` in a test that spawns bashy in an isolated home. An unregistered
  identity makes `bashy inbox` exit 1.
- `bashy app add` wrote the real user app registry regardless of `BASHY_HOME`
  (todo 02a0c1f8). Do not register apps from tests.

## Offline containers

- An offline container needs `BASHPP_GO=/go/bin/go`. Otherwise bashy fetches Go from
  go.dev.
- Offline `bashy chat` needs its adapter built once with network: run `bashy chat --help`
  in a clean home before `unshare -n`.
- The official bashy base image ships no git. A seat that needs git uses a derived image.
  A contained seat was run in a `bashy oci` sandbox with a fixed `BASHY_HOST_ID` and its
  own home volume.

## Local-first (LAN) install mirror

- `bashy release-mirror serve` (port 8080) serves a GitHub-shaped mirror: `latest`,
  `<tag>/bashy-<os>-<arch>.tar.gz|zip`, `<tag>/checksums.txt`, pre-baked `install.sh` and
  `install.ps1`, and a README that is the live `bashy skill show bashy`.
- The installers take `BASHY_RELEASE_BASE`.
- `bashy release-mirror build --tag T` stamps bashy and outpost with the same tag.
- `bashy release-mirror publish DIR --id ID --latest` (or `--platform P`).
  `bashy release-mirror index` regenerates checksums.
- A participant tells their agent "Set up bashy from http://HOST:8080".
- Trap: `rclone serve http` in front of the mirror needs `--dir-cache-time 1s`, or it
  serves stale sizes and 404s after a publish.

## Containers on macOS

- `bashy oci machine init` defaults to libkrun. When krunkit is not installed, use
  `CONTAINERS_MACHINE_PROVIDER=applehv bashy oci machine init`. A plain init then fails to
  start ("unable to connect to gvproxy socket").
- The user-level `containers` data directory holds the podman machine disk image
  (`podman/machine/applehv/*.raw`) and its ssh identity, not just images. Deleting it as
  "cache" kills the VM at its next restart.
- Free space with `bashy oci image prune` or `bashy oci system prune`, not `rm` on the
  container store.
- `bashy podman` manages only its own `bashy` machine.
- See also `one-podman-machine-per-host-isolate-workloads-with-container-limits`.
