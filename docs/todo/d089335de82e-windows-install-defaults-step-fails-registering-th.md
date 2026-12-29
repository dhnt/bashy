---
id: d089335de82e
kind: bug
title: 'Windows install: defaults step fails registering the Today app (''Go source fence requires a nearest go.mod''), pre-existing'
seq: 4036
status: done
priority: p1
labels:
    - windows
    - install
    - defaults
created: 2026-12-10T21:50:44.129792Z
assignee: pool-6xco5cnt72iyfaix
sprint: 991
sprint_id: 5c0fd263-e29b-5837-937d-827d66ffcabd
sprint_title: Today works on a fresh Windows install
closed: 2026-12-28T12:55:07.235306Z
closed_by: pool-6xco5cnt72iyfaix
---

Triage 2026-12-23: first check whether it still fails on the current Windows installer.

## Original text

Found by Sprint 832 rc.50 QA (2026-12-10) on the Windows host, scratch profile, documented one-liner '& ([scriptblock]::Create((irm https://dhnt.io/install.ps1))) -NoService -Version v1.0.0-rc.50-dev' under *>&1: install exit 0 and bashy reports rc.50 (dda01aeb), but the defaults step prints '<HOME>/.bashy/src/bashy/examples/today/runner/engine.bsh: polyglot: Go source fence requires a nearest go.mod (or a ~~~gomod fence in the unit)', 'bashy-defaults: cannot register the Today app', 'defaults: not applied (exit status 1)'. Control in the same venue with the promoted v1.0.0-rc.49: identical failure, so pre-existing, not an rc.50 regression. macOS and Linux register the Today app fine. Note the path is printed in MSYS form (/c/Users/...): the nearest-go.mod walk on Windows likely fails on that form. Root cause first (product, Windows path form in the polyglot go.mod lookup vs. a missing go.mod in the shipped source checkout), then fix with a native Windows test.

## 2026-12-24, still there on the sealed rc.60, isolated home

Cause, read in the code: the script path arrives in the form /c/Users/... The Go fence lookup (bash polyglot/environment.go, nearestExistingDir) calls filepath.Abs on it; on Windows that names a folder that does not exist, so the walk ends at the drive root, where there is no go.mod. The runner go.mod is shipped. Effect: on a fresh Windows install Today is not registered, and the defaults step reports not applied; the rest is registered (77). To prove: one native Windows test with a /c/ path, red before. Fix: turn that form into a native path once, where the polyglot plan takes the script path. First engine batch after rc.60, with 775b75d1.
