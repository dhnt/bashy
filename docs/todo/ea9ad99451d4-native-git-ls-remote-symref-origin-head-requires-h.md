---
id: ea9ad99451d4
kind: bug
title: Native git ls-remote --symref origin HEAD requires host git on an isolated PATH
seq: 5054
status: todo
priority: p2
created: 2026-12-22T11:36:53.722095Z
---

Backlog since 2026-12-23 (from Sprint 952): needs host git only for ls-remote --symref. With b8af17434292.

## Original

Reproduced in fresh HTTPS submodule checkouts with bashy 38f0fd4 and yoke be70572a. NativeLsRemote in git/lsremote.go refuses --symref and named or HTTPS transports. exec.go invokes compatibility fallback so the same query appeared to succeed with host Git on PATH. Sprint 385 public-root needs the advertised default branch to bind the fetched tip without host programs. Verify native and upstream output on a named fixture plus a public HTTPS origin with no git binary on PATH. Related b8af17434292, 0e3b6769659c and 6dc4bb61e571.
