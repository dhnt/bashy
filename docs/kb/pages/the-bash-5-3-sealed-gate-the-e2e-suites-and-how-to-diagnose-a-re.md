---
id: 01a2933c-5795-7ea2-aaa5-099d31db4d78
seq: 54
form: page
type: runbook
title: The Bash 5.3 sealed gate, the e2e suites, and how to diagnose a red test
description: How the sealed Bash 5.3 gate is run and quoted, the commands for the shaping smoke, group-shaping, browser extension and hosted-starters suites, known baseline and load flakes, and the checks that separate a venue or test red from a product red; WHEN a gate count is not 86/86, a suite goes red under load, a summary line looks green, you bisect a failure, or you run one of the e2e suites.
tags:
    - bash-gate
    - e2e
    - diagnosis
    - flakes
    - testing
    - bisect
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:35Z"
---

# The Bash 5.3 gate, the e2e suites, and diagnosing a red

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The standing instructions in `CLAUDE.md` own the root-cause-first rule. This page adds the commands and the known traps.

## The sealed Bash 5.3 gate

- The authoritative gate is the sealed container run: sealed image, non-root uid, hexdump baked in. The result is 86/86 by fixture name in BOTH modes: plain (`BASH53_BASHPP=0`) and dialect on (Bash#).
- Run it on the gate host: `BASH53_OCI=podman bashy dag test-bash-gate`.
- Integration: `bashy oci run ... localhost/bashy-build:<tag>` with `./bin/bashy dag test`.
- Quote only the sealed-container result. Never quote a root or self-container count as a baseline.
- A run as root through the self-container script gives 79/86. The seven are `execscript`, `glob-test`, `intl`, `new-exp`, `printf`, `redir` and `test`, and the cause is environmental: root, no hexdump, no locales. The gate now refuses root.
- The old dialect-on "79+7" figure is stale.
- "79/86" has been four disjoint fixture sets: the root, no-hexdump, no-locale venue; dialect-on `func`; a regression since fixed; Windows gaps. So compare failing fixture NAMES against the last green evidence, never counts.
- Reproduce in the sealed lane at the same commit before changing code. Fix an environment failure in the venue or a preflight, never in the engine.
- Record: `docs/bash53-gate-79-86-findings.md`.
- Shared engine or CLI changes need both the Bash and POSIX checks and the Bash# regression checks.

## Shaping smoke

- `scripts/test-shaping-hello-world.sh BIN`, with `SHAPING_SMOKE_DOM_TEST` set to a prebuilt verifydom test binary, inside a Chromium image with `--network host`.
- Expected: 27/27 checks. The DOM checkpoint must run, not be SKIPPED.
- Negative control: `SHAPING_SMOKE_BREAK=greeting` must fail.

## Group-shaping and TaaS e2e

- `bashy dag test-group-shaping-e2e` (62 checks, fake accounts). The executable truth is bashy `tests/group-shaping-e2e/{README.md,sandbox.py}`. The TaaS suite is bashy `tests/taas-e2e`.
- Build bashy, outpost, delegate and the yoke adapters (llm, offer, files) into `GROUP_SHAPING_BIN`.
- Set `GROUP_SHAPING_PYTHON` to a cached standalone python.

## Browser extension matrix

- 3 by 2: macOS, Linux, Windows by Chrome, Edge.
- On the gate host:

```bash
BASHY_BROWSER_LIVE=1 BASHY_BROWSER_EXT_CHROME=<browser> go test ./pkg/browser/live -run TestExtensionE2E
```

- Linux Edge: the .deb unpacked with `dpkg -x`.
- Windows: build with `GOOS=windows go test -c`, run from WSL with `WSLENV` passing both variables. Use the Chrome for Testing zip and the installed Edge.
- macOS is checked live on the dev box. No Chrome suites run there.

## Hosted starters e2e: read the rows

- `tests/hosted-starters-e2e` prints only a `SUMMARY ...` header. A grep for `^SUMMARY` always looks green.
- Results are lines of the form `ROW starter=X step=Y result=...`. Count ROW PASS, NOT_APPLICABLE and other every time.
- The e2e has two deadlines: the runner cap in `cmd/runner` and the scenario context in `cmd/scenario/matrix.go`. Raise both.

## Shaped-app checks

- Example-app tests run inside the shaped-app fork check, where only the module is cloned. `../` files are absent and bashy stderr hints are present.
- Read the sealed evidence record `bashy/src/.evidence/*.json` for the failing check's real output.

## outpost tests

- outpost tests need `-tags fb_archives`.
- Known venue or TTY-only failures: `TestFolderDownloadFormatCoverage`, `TestSSHProxyDirectFirstNeitherFailsFastNoPrompt`.

## Known baseline reds: name them, do not chase them

- yoke `TestDOMGenieReviewBar` (todo 871401e0).
- ycode `TestHarnessStreamWaitsForAppendNotifications` under `go test -short`.

A pre-existing failure is tracked, not repaired inside a story.

## Known flakes under load

- `go test ./...` exceeds the 10-minute timeout in `cmd/bashy`, `examples/desk` and `internal/agentos` at 4 CPUs.
- `TestInboxWatcher*`, the startup 15 ms budget, sprint-watch, subreaper and desk-fork tests.
- Classify a red under load by re-running with `-count=3` on both baseline and candidate.

## Diagnosis checklist

1. Confirm the run was in the official image on the gate host. If not, rerun there first.
2. Read the full failure list, and read per-row results, not a summary header.
3. Rerun the failing tests alone at the previous commit in the same venue before blaming the change.
4. Run a control on the previous release before calling a QA red a regression.
5. When bisecting, verify BOTH endpoints. `git bisect start BAD GOOD` trusts GOOD; an untested "good" once blamed the wrong commit. Run the test at GOOD first.
6. Check for an inherited agent identity (prove with `env -i` on the base commit) and for a stale `bin/bashy`.
7. Classify: product, test or venue. Record it. Fix it where the cause lives.

## POSIX non-pass results

- Demonstrate each cause before asking the certification authority. Do not assume from what the tests printed.
- 53 symlink results once traced to the host kernel: the Linux VFS refuses to create a symlink with an empty target, while POSIX says `symlink()` must not validate the target.

## Go gotchas that produced silent no-ops

- A file named `*_windows.go` is GOOS-constrained by its name. Rename it if it must build everywhere.
- Adapter verbs (llm, files) must blank-import the packages whose `init` wires hooks, for example `pkg/offer`.
- A change under `bashy/examples/*` must regenerate the embedded mirror in the same commit, or main goes red and a worker's verify inside `examples/<x>` cannot see why:

```bash
go generate ./internal/agentos/adapterembed
go test ./internal/agentos -run TestEmbeddedAdaptersMatchSourceTree
```

## The contained (air-gap) gate

- Do not regenerate `docs/airgap-image.md` to make the contained gate green (owner, 2026-12-13). Fix the image.
- 43 adapter-served verbs (weave, mod, gate, sdlc, schedule, meet, ask, otel and others) do not run in the FROM-scratch offline image (todo db829904).
