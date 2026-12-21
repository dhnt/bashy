---
id: 9812913cb5b8
kind: bug
title: 'bashy dag install prints ''dag: effect cap: target "build-bash": "go-product.sh" needs unknown not in Effects'' on every run'
seq: 4947
status: done
priority: p2
labels:
    - dag
reporter: claude-opus5.5
created: 2026-12-21T09:43:43.11493Z
assignee: claude-opus5.5
sprint: 948
sprint_id: 6b691ac5-3c0f-59b0-8cac-4be344d2a4a7
sprint_title: 'Bashy self-build under bashy: close the gaps the new-machine build found (submodule status, home-source refresh, pipe noise, dag effect cap)'
closed: 2026-12-21T10:12:34.742155Z
closed_by: claude-opus5.5
---

Seen on every 'bashy dag install' in the bashy submodule during the new-machine build (bashy 8a9730f0, f2e1c951; dev builds). Full line: dag: effect cap: target "build-bash": "go-product.sh" needs unknown not in Effects: cred,destroy,exec,net,read,write. Non-fatal: install continues and exits 0. The effect classifier gives scripts/go-product.sh the effect 'unknown', which no Effects list can declare. Same class as 44e3db92 (browser openers classify as unknown), a different command. Expected: go-product.sh classifies to concrete effects (it wraps go build), or build-bash can declare what it needs, so the line goes away. Fix with a test that runs the dag effect check on build-bash. Root cause not yet investigated.

## Root cause, 2026-12-21

`yoke/pkg/dag/interp_cap.go`, `classifyCommand`: a body command that is not bashy itself is classified by its basename in the atlas, else by an author's `@effects` vouch (only a Bash# function can give one), else `unknown`. bashy's `build-bash` (also `build-sh` and two other targets in bashy `dag.md`) runs `scripts/go-product.sh` directly, a `#!/bin/sh` script. A repo script is not in the atlas, so the advisory cap reported `"go-product.sh" needs unknown` once per install. Sibling targets run their scripts as `"$BASHY_EXE" scripts/x.sh`, which the same function already classifies as `exec` ("a child process it no longer governs, not an unknown leaf"), so they are silent.

Fix: apply the same rule to a program run by its path (`scripts/x.sh`, `./tool`, `.\tools\gen.cmd`) that neither the atlas nor a vouch classifies: `exec`. The atlas still wins for a path to a tool it knows (`/usr/bin/pwd` is `read`), and a bare unknown name (`sh`) still reports `unknown`. A target that does not declare `exec` still gets a report (`"x.sh" needs exec`). Running the scripts through bashy instead would change their interpreter, so `dag.md` stays as it is. Tests: `TestCapRecursiveBashyClassifiedByVerb` (new path cases) and `TestCapPathScriptIsExec` (a dag body runs `./x.sh`: silent under `exec`, reported under `read`). Without the fix, the e2e test shows the install's exact line.
