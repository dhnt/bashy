---
id: 56deebcd98c1
kind: refactor
title: 'S990.1 Cut dead weight: unused Ollama runner, symbol table off Linux, Swagger pages, Kubernetes library'
seq: 1798146076
status: done
priority: p1
created: 2026-12-26T04:12:51.890095Z
assignee: claude-opus5.6
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-26T14:43:31.461377Z
closed_by: claude-opus5.6
---

About 70 MB on macOS. First confirm that nothing in the default build uses the embedded runner (bashy ollama refuses there). Linux keeps its symbol table. Replaces the dropped Sprint 677 stories ec0a696b907c, 1e3c44f8169c and the Swagger half of 8c8f2d577d2a. Starts after Sprint 987. Done when: sizes before and after per system are recorded, and dks, files and ollama behave as before.

Plan: docs/plan-empty-shell-and-optional.md

**Brief (2026-12-26).** Sizes and reasons: "Ready to build" in the plan. Expected on macOS arm64: 264 to about 183 MB. Start from heads after Sprint 987 lands. Four commits, each with the size before and after on macOS, Linux and Windows:

1. Runner: `tools/release/dist.go` stops setting `embed_runner` and staging the runner for the stock program; adjust its closure and tests. `scripts/build-host-release.sh` keeps it. `bashy runner` in the stock program says which build has it.
2. Symbol table: keep `-s` unless the target is Linux, in `tools/release/dist.go` and where `dag.md` does `${LDFLAGS#-s }`. Linux must keep it (`runtime.fwdSig`); `elfaudit --bashy-signal` proves both.
3. Kubernetes: `dks use @scope:` and `dks list` call bashy's own kubectl (`config set-context`, `get namespaces -o json`, `create --raw` for the access review) in place of client-go. Never the system's kubectl. Keep the cases of `dks_scope_test.go`, an access-review error included.
4. Swagger: drop the page in the filebrowser fork, then bump. The address answers 404.

Checks: unit tests of the touched packages, the release tool's tests, `dks`, files page and `ollama` before and after.
