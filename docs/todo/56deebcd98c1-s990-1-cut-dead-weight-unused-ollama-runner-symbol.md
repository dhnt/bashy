---
id: 56deebcd98c1
kind: refactor
title: 'S990.1 Cut dead weight: unused Ollama runner, symbol table off Linux, Swagger pages, Kubernetes library'
seq: 1798146076
status: todo
priority: p1
created: 2026-12-26T04:12:51.890095Z
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
---

About 70 MB on macOS. First confirm that nothing in the default build uses the embedded runner (bashy ollama refuses there). Linux keeps its symbol table. Replaces the dropped Sprint 677 stories ec0a696b907c, 1e3c44f8169c and the Swagger half of 8c8f2d577d2a. Starts after Sprint 987. Done when: sizes before and after per system are recorded, and dks, files and ollama behave as before.

Plan: docs/plan-empty-shell-and-optional.md
