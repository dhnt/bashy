---
id: c1e46467f81c
kind: bug
title: 'bashy git refuses ''git submodule status'': the last line of script/bootstrap.sh fails on a host where bash is bashy'
seq: 4945
status: done
priority: p0
labels:
    - git
    - onboarding
reporter: claude-fable5.2
created: 2026-12-21T09:14:44.319698Z
assignee: claude-opus5.5
sprint: 948
sprint_id: 6b691ac5-3c0f-59b0-8cac-4be344d2a4a7
sprint_title: 'Bashy self-build under bashy: close the gaps the new-machine build found (submodule status, home-source refresh, pipe noise, dag effect cap)'
closed: 2026-12-21T09:53:12.691654Z
closed_by: claude-opus5.5
---

Found 2026-12-21 on the new dev machine, after the three fixes recorded on todo b0f81504 (`submodule update --init --recursive`, `submodule foreach`, a pull that moves a pin).

State: under bashy alone, `script/bootstrap.sh` now hydrates every submodule, runs its `foreach` repair and installs the hooks. It then exits 1 at its closing summary, line 45, `git submodule status`: "git submodule is not served by bashy's native git engine". All the real work is done by then; only the exit status and the summary are lost.

Why it was not fixed with the others: git prints, for each submodule, the checked-out commit, the path and the output of `git describe` for that commit, falling back through `describe --tags`, `describe --contains` and `describe --all --always`. The engine's `describe` serves only `--exact-match`. A faithful `submodule status` needs the general nearest-tag describe and the fallbacks (unique abbreviation length included), with parity tests against host git. That is a feature of its own, not a flag.

Fix: native `describe` (default, `--tags`, `--all`, `--always`, `--contains` or a stated limit), then `submodule status [--cached] [--recursive] [PATH...]` on top of it: prefix ` `, `-` (not initialised) or `+` (checkout differs from the pin), one test per case against host git.

Until then, on a bashy-only host: run the bootstrap with the system bash, or ignore the final status.

## Progress, 2026-12-21

Fixed on the owner's instruction, in yoke `23328738` and bashy `c8f18893`.

- `git describe [--tags] [--all] [--always] [COMMIT]` is native and follows git's own walk (one name per commit by priority and tagger date, newest commit first, at most ten candidates, smallest depth). `--exact-match` is unchanged; `--long`, `--abbrev`, `--contains`, `--dirty`, `--match` are still not served.
- `git submodule status [--cached] [--recursive] [PATH...]` is native, from the top of the work tree, with the same name fallbacks git uses. Where git would name a commit from a tag that descends from it (`describe --contains`), the command declines with the usual hint and does not guess.
- Tests compare with host git: 54 describe cases over a history with a merge, annotated and lightweight tags and a repository with no tag; submodule status clean, moved off the pin, `--cached`, by path, `--recursive`, never checked out. All pass on the gate host (git 2.43).
- On the old dev machine (git 2.50), a scratch build's `submodule status` and `submodule status --recursive` were byte-identical to host git over the umbrella's 19 submodules (28 lines with nested ones).
- Left open: confirm `script/bootstrap.sh` exits 0 under bashy on the new host, then close.

## Confirmed on the new dev machine, 2026-12-21

Umbrella d99c555a, bashy c8f18893, yoke 23328738. Installed dev (c8f1889), with the bashy home source refreshed to c8f18893.

- `script/bootstrap.sh` run directly (bash and git are bashy's): rc=0. It ran to the end: the hook install, the "Subprojects:" list from native `git submodule status`, then the quick-checks text.
- Parity with host git 2.50.1 (Apple Git-155) from the umbrella root: `git submodule status` (19 lines) and `--recursive` (28 lines) are byte-identical, rc 0 on both sides. `git describe --tags`, `--all` and `--always` in yoke and bashy: all six identical in output and rc.
- Still printed by the bootstrap: five exit-141 recommendation lines from the foreach repair's `| head -1`. That is todo 514a5aca, not this story.
