---
id: e9e1eaf75da3
kind: task
title: 'F1.1 one ref package and ''bashy show REF'': kind:id refs for item, sprint, change, room, msg, ask, run, release'
seq: 4223
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-13T08:28:31.749405Z
---

Problem: six-plus ID schemes and informal prefixes (todo:, mb:, sprint:#N, approve:, room:) with no resolver.
Change: one Go package parses kind:id and dhnt:<kind>/<id>, resolves through each owner's existing store (read-only); old prefixes accepted as aliases. 'bashy show REF [--json]' prints the record and its links; an unknown ref error names the kinds and the list command for each.
Acceptance: table test per kind incl. aliases; show works for a todo, a sprint, a meet room, an mb post, an ask request.
Design: docs/design-bashy-fabric.md
