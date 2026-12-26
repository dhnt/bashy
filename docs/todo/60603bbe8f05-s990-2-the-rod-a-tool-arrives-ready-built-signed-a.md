---
id: 60603bbe8f05
kind: feature
title: 'S990.2 The rod: a tool arrives ready-built, signed and pinned on first use, with an offline set'
seq: 1798146077
status: todo
priority: p1
created: 2026-12-26T04:12:52.267775Z
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
---

Covers todos 8635d6757a7c and 4f8f81c2ad8c. Record prior art and security pitfalls first. Done when: on a clean machine with no Go toolchain a tool runs by name on macOS, Linux and Windows; a changed file is refused; after self bootstrap, export and import on a machine with no network, every tool named in the profile runs (reuse Sprint 654, no second offline format), and without it the error names the fix.

Plan: docs/plan-empty-shell-and-optional.md

**Brief (2026-12-26).** Prior art, pitfalls and measurements: "Ready to build" in the plan. In this order, each its own delivery:

1. Find why `watch`, `tree`, `tar`, `why`, `atq`, `atrm` and `stat` link large libraries, and cut that.
2. One ready-built file for the small tools, chosen by name, for each released system; it was 6.3 MB for 56 tools.
3. Tools that bashy downloads run through the downloader inside bashy, with no wrapper program.
4. Hashes for every file and system are committed in bashy (`binmgr` `RequireCommittedPin`). No hash, a wrong hash or a file over its stated size is refused, and the error names the fix. Building from source stays for a tool that a person shapes.

A shaped copy of a tool still wins over the ready-built one. Tests: each refusal, first use with no Go toolchain, and the offline set.

**Part 2 changed (2026-12-26).** No combined file now. 61 of the 63 small tools are already linked into bashy; the front door runs that copy in a child of itself, as the scratch build does (`--bashy-scratch-adapter`). A shaped copy still wins. Test: with no Go toolchain, no network and an empty cache every small tool runs by name and nothing is built. Part 1 is approved and merges together with part 2.
