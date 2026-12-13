---
id: 1de78da8d9ce
kind: enhancement
title: 'S858-4 connect catalog: Copilot CLI entry, cursor level raised, grok note rechecked'
seq: 4278
status: todo
priority: p2
labels:
    - vendor-assistant
created: 2026-12-13T12:28:11.216958Z
sprint: 858
sprint_id: 162a9582-14d0-59e9-a162-532f25fe9cbc
sprint_title: Copilot and Cursor/Grok front doors; one word, vendor first
---

Problem: connect_recipes.yaml has vscode (L2), cursor (L0) and grok (L0, guided sheet) but no Copilot CLI entry, and the cursor entry predates its CLI.
Change: add a Copilot CLI entry; raise cursor to the level its CLI supports; recheck the grok note that xAI rejects localhost against the hosted gateway route. Covers the Cursor CLI part of todo e6865745cdf0 (S857-6); that story keeps its other tools.
Acceptance: connect recipe validation tests pass; bashy vendor-recheck reports OK for the new source and reference URLs; bashy connect --gateway for each new entry passes with the fake gateway and browser (connect_gateway_test.go pattern).
