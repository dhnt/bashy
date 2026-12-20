---
id: 01a2933c-58b5-7d3e-92e8-92ba35b437a2
seq: 56
form: page
type: runbook
title: 'Licensed POSIX conformance runs: Profile D only, fixed scope, and when a run is needed at all'
description: Which profile the licensed POSIX run uses, the exact driver commands and the ones that must not be used, the fixed certification scope, how evidence is keyed to the shell and coreutils commits, and the mechanics of a run host; WHEN you launch, resume, accept or are handed a licensed POSIX run, see `test-posix-shell` or a Profile B option, decide whether a change needs a new run, or report non-pass results.
tags:
    - posix
    - conformance
    - profile-d
    - certification
    - evidence
    - coreutils
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:35Z"
---

# Licensed POSIX conformance runs

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

Read this before any licensed run. The profile mix-up below recurred three times and cost hours, tokens and host money each time.

## The full run is Profile D, and only Profile D

(owner, 2026-12-09)

- **Profile D** is the full run for release or certification: pure Go. Our shell plus our coreutils, every POSIX utility a Go applet, zero GNU or system providers.
- **Profile B** puts GNU utilities around the shell. It is only for the shell-only test: the 493-TP shell set, `bashy dag test-posix-shell`.
- `test-posix-shell` in the product dag files is Profile B. It is not the utilities test. Agents kept running it by mistake.
- The phase-gate approval checks commits and the scope label, not the profile. Nothing stops a wrong-profile run except the agent reading the driver.

## Where the runbook is

- The bashy kb page `full-profile-d-posix-runbook`.
- `bashy dag test-posix-profile-d`, in both the bashy and the engine repositories, prints the sequence.

## Driver commands

In the harness kit, with a fresh state directory:

```bash
standalone/profile-d-do.sh prepare --create-ephemeral <name>
standalone/profile-d-do.sh launch <arm>
```

The layout is split: the shell from the engine repository's `cmd/sh`, the utilities from the coreutils repository's `cmd/coreutils`.

Do NOT use:

- `scripts/profile-d-do.sh`. It refuses at the phase gate with "standalone shell target differs".
- `do-bootstrap-and-run.sh`. It defaults to `--profile B`.
- `do-build-gnu.sh`, or any GNU reference arm.

Before launching, resuming or accepting a handed-over full run, read its driver and its state. They must say `profile=D` and `image.profile D-only`. Otherwise stop and tell the owner.

## Run mechanics

- A host whose arm name is already recorded cannot be prepared again. Use a fresh host.
- Clear a dry run's state file before the real run.
- Resume an interrupted prepare with `profile-d-do.sh prepare --adopt <name>`.
- Never commit to the harness kit while a run is prepared or live. The approval check requires the local kit HEAD to equal the approved harness revision.
- A full Profile D arm takes about 7 hours on a 2-vCPU, 4 GB host.

## The run host image

(owner, 2026-12-09)

- Run hosts boot a golden image built from a frozen apt snapshot: suites noble and noble-updates, no security pocket.
- Run hosts never run apt. Bootstrap verifies the pinned dpkg manifest.
- Why: a half-published upstream security release broke a top-level-only version pin on live mirrors.

## Certification scope is fixed

- 117 sets run. 102 base targets gate. 14 optional targets do not.
- The 102 mandatory targets are 92 Go applets plus 10 shell commands, with zero external providers, plus gencat in Go.
- The 14 optional targets, which do not gate: `ar bg ctags ex fc fg jobs localedef make more nm strip talk vi`.
- Never offer profile options, add utilities, or work on the optional 14.
- A run selection may hold only sets among the 102. An optional set once made a run unsealable.
- Split non-pass results into in-claim and out-of-claim first. Report in-claim first.
- The repeatable result is the sorted result table (set, purpose, result code) with one checksum. Journals are never byte-identical.

## When a new run is needed

(owner, 2026-12-10)

Licensed POSIX evidence is keyed to the shell commit (the engine repository) and the coreutils commit only.

- Both commits unchanged: cite the last run. No new run.
- Utilities changed:
  1. Run the free pre-check on the gate host.
  2. Find the changed sets: `git diff BASELINE..CANDIDATE -- cmds tool` in coreutils. Shell sets only if the shell changed.
  3. Run a targeted run of only those sets, about 3 minutes per set.
- The full 117-set Profile D run (7 to 8 hours) happens only at a certification milestone or after a broad shared-code change.
- Do not rerun the licensed gate until the owner approves. Land every pending change and freeze first, because each run binds to one commit (owner, 2026-12-08).

## Non-pass results

- Demonstrate each cause before asking the certification authority. Do not assume from what the tests printed.
- Example: 53 symlink results traced to the host kernel. The Linux VFS refuses to create a symlink with an empty target, while POSIX says `symlink()` must not validate the target.

## Which engine a shell fix must land in

- bashy's shell and Bash# engine is the `github.com/qiangli/bash` module, mounted at `bash/`. It is not `sh/`. A fix in `sh` never reaches bashy, and the two trees have diverged. A story dispatched to `sh` once passed its tests while bashy still showed the defect.
- Before any interpreter, evaluator, lower, polyglot or syntax story, run `grep qiangli/bash go.mod` in the consumer.
- Prove a fix:
  1. `go mod edit -replace github.com/qiangli/bash=DIR` in the consumer.
  2. Check the built binary with `go version -m`.
  3. Run the real script on the gate host.
