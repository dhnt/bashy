---
id: c1e46467f81c
kind: bug
title: 'bashy git refuses ''git submodule status'': the last line of script/bootstrap.sh fails on a host where bash is bashy'
seq: 4945
status: todo
priority: p0
labels:
    - git
    - onboarding
reporter: claude-fable5.2
created: 2026-12-21T09:14:44.319698Z
sprint: 948
sprint_id: 6b691ac5-3c0f-59b0-8cac-4be344d2a4a7
sprint_title: 'Bashy self-build under bashy: close the gaps the new-machine build found (submodule status, home-source refresh, pipe noise, dag effect cap)'
---

Found 2026-12-21 on the new dev machine, after the three fixes recorded on todo b0f81504 (`submodule update --init --recursive`, `submodule foreach`, a pull that moves a pin).

State: under bashy alone, `script/bootstrap.sh` now hydrates every submodule, runs its `foreach` repair and installs the hooks. It then exits 1 at its closing summary, line 45, `git submodule status`: "git submodule is not served by bashy's native git engine". All the real work is done by then; only the exit status and the summary are lost.

Why it was not fixed with the others: git prints, for each submodule, the checked-out commit, the path and the output of `git describe` for that commit, falling back through `describe --tags`, `describe --contains` and `describe --all --always`. The engine's `describe` serves only `--exact-match`. A faithful `submodule status` needs the general nearest-tag describe and the fallbacks (unique abbreviation length included), with parity tests against host git. That is a feature of its own, not a flag.

Fix: native `describe` (default, `--tags`, `--all`, `--always`, `--contains` or a stated limit), then `submodule status [--cached] [--recursive] [PATH...]` on top of it: prefix ` `, `-` (not initialised) or `+` (checkout differs from the pin), one test per case against host git.

Until then, on a bashy-only host: run the bootstrap with the system bash, or ignore the final status.
