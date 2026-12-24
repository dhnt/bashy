---
id: dfc31b82a215
kind: bug
title: 'Shape: refuse a wish from an assistant without a terminal before a candidate is recorded'
seq: 5194
status: todo
priority: p2
labels:
    - shaping
created: 2026-12-24T09:07:26.875232Z
---

An assistant without a terminal that runs 'bashy shape wish' is refused only when the wish reaches bashy delegate. By then a candidate with status failed is already recorded. Seen on the gate host in tests/hosted-starters-e2e, rows copy/3 and copy/4 (story 5e0a645cc358). Wanted: refuse first, with the same recovery text, before a candidate or a workspace exists. Contract first: one assertion in shapeware/shape/CONTRACT.md (refused, nonzero exit, no new candidate), then the code. Related: the todo that names this case in the shape contract and adds the MCP route to the text. Tests: the row copy/8-detached-refused must stay green.
