---
id: b0f815044232
kind: bug
title: bashy git refuses submodule update --init --recursive and pull --ff-only; script/bootstrap.sh fails on a host where bash is bashy
seq: 4942
status: todo
priority: p0
labels:
    - git
    - onboarding
reporter: claude-fable5.2
created: 2026-12-21T08:24:25.952013Z
---

Found 2026-12-21 on a new macOS host with bashy v1.0.0-rc.57 installed and no prior setup, while building bashy from source by the kb route.

What happened:
- `script/bootstrap.sh` starts with `#!/usr/bin/env bash`. On a host where the bashy shim answers for `bash`, `git` inside the script is the bashy git applet.
- Its first command, `git submodule update --init --recursive`, exits 1: "git submodule is not served by bashy's native git engine. update --init [PATH...] runs natively; status, foreach, sync and the other forms need a host git (--external)". With `set -e` the script stops, so no submodule is hydrated and nothing can be built.
- Separately, `git pull --ff-only origin main` is refused: "unknown flag: --ff-only".

Both are documented git flags (owner rule 2026-12-05: a legitimate flag an applet refuses is a p0 product defect).

Cause: product defect in the bashy git applet. Classification by the agent on the new host; reproduced there by running the command alone.

Unblock used on that host: run the bootstrap under the system bash so the host git is used. That is not the fix.

Fix: serve `submodule update --init --recursive` natively (the script's exact form) and accept `pull --ff-only`, each with a test against git's documented behaviour. Until then the onboarding route in the kb page "build and shape bashy after installing it" fails on a bashy-only host.
