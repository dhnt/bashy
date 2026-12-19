---
id: 1a2943633414
kind: task
title: 'Python fence provisioning 404s on Linux scratch images: pinned Alpine musl loader URL is gone, and BASHPP_PYTHON cannot bypass it'
seq: 573
status: todo
priority: p2
created: 2026-12-19T18:15:56.282219Z
---

Found in Sprint 937 S937.1 on the gate lane (official image localhost/bashy-build:v1.0.0-rc.52-go1.27.5, candidate bashy d07c64ec built -tags bashy_scratch, uid 10001). A ~~~python fence fails before running: 'polyglot: Python runtime unavailable: python: musl loader: GET https://dl-cdn.alpinelinux.org/alpine/v3.24/main/x86_64/musl-1.2.6-r2.apk: HTTP 404'. Same with the image's own bashy. Setting BASHPP_PYTHON=/opt/python/bin/python3 does not help: in bash/polyglot/environment.go the ToolResolver error returns before the BASHPP_PYTHON override is applied (override only replaces the executable after a successful resolution). VIRTUAL_ENV does bypass it (activePythonRuntime is checked first). Two gaps: (1) pinned apk URL rot (Alpine drops superseded revisions; pin a mirror/archive or digest-cached copy); (2) BASHPP_PYTHON should short-circuit resolution. Error also lacks a fix command. Not fixed in 937 (no product changes in scope).
