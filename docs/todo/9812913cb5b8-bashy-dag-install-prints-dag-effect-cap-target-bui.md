---
id: 9812913cb5b8
kind: bug
title: 'bashy dag install prints ''dag: effect cap: target "build-bash": "go-product.sh" needs unknown not in Effects'' on every run'
seq: 4947
status: todo
priority: p2
labels:
    - dag
reporter: claude-opus5.5
created: 2026-12-21T09:43:43.11493Z
sprint: 948
sprint_id: 6b691ac5-3c0f-59b0-8cac-4be344d2a4a7
sprint_title: 'Bashy self-build under bashy: close the gaps the new-machine build found (submodule status, home-source refresh, pipe noise, dag effect cap)'
---

Seen on every 'bashy dag install' in the bashy submodule during the new-machine build (bashy 8a9730f0, f2e1c951; dev builds). Full line: dag: effect cap: target "build-bash": "go-product.sh" needs unknown not in Effects: cred,destroy,exec,net,read,write. Non-fatal: install continues and exits 0. The effect classifier gives scripts/go-product.sh the effect 'unknown', which no Effects list can declare. Same class as 44e3db92 (browser openers classify as unknown), a different command. Expected: go-product.sh classifies to concrete effects (it wraps go build), or build-bash can declare what it needs, so the line goes away. Fix with a test that runs the dag effect check on build-bash. Root cause not yet investigated.
