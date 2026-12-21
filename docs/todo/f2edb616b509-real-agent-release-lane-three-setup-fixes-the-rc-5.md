---
id: f2edb616b509
kind: task
title: 'Real-agent release lane: three setup fixes the rc.59 run needed (agent profile overlay, GNU timeout via bashy, system bash harness on macOS)'
seq: 5018
status: todo
priority: p2
labels:
    - release
created: 2026-12-21T23:39:44.05538Z
---

rc.59 test-shaping-real-agent on the macOS dev box needed, before any generation: (1) SHAPING_SMOKE_AGENT_PROFILE as a private overlay of symlinks only (copied by cp -RP, no credential copied): .claude, .claude.json, .codex, Library/Caches/bashy/bin (bashy's vendor tools; without it the delegate under the disposable HOME points at a non-existent claude binary) and Library/Keychains (macOS finds the login keychain through HOME; without it claude reports loggedIn false). (2) A run-scoped PATH shim 'timeout' that execs the candidate's bashy timeout by ABSOLUTE path (the harness swaps HOME, so a $HOME path breaks); macOS has no GNU timeout and command -v does not see bashy's in-process timeout (24cf12e7). (3) The harness interpreter: run it under the system bash on macOS (a shim 'bash' -> /bin/bash), because bashy and the drop-in bash hang in its env-cleanup loop (13b29471); the product under test stays BASHY_SMOKE_BIN. Also: the prebuilt checkpoint test binary still runs 'go env' in TestMain, so go must be on PATH despite the harness comment that a prebuilt binary needs no Go; and the claude worker needs a hub vault credential that a disposable BASHY_HOME cannot see (claude generation waived for rc.59 as venue). Fix direction: the lane prepares these itself (a profile builder, an explicit 'bashy timeout', a harness that does not depend on the host bash), and the checkpoint binary stops calling go.
