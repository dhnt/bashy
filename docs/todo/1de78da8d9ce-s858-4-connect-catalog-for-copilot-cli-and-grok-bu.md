---
id: 1de78da8d9ce
kind: enhancement
title: S858-4 connect catalog for Copilot CLI and Grok Build
seq: 4278
status: done
priority: p2
labels:
    - vendor-assistant
created: 2026-12-13T12:28:11.216958Z
assignee: codex-fe457f28
sprint: 858
sprint_id: 162a9582-14d0-59e9-a162-532f25fe9cbc
sprint_title: Copilot and Grok Build front doors; one word, vendor first
closed: 2026-12-14T12:19:59.204003Z
closed_by: codex-fe457f28
---

Add Copilot CLI and Grok Build entries. Preserve hosted Grok connector guidance, verify public gateway requirements.
Acceptance: connect recipe validation tests pass; bashy vendor-recheck reports OK for the new source and reference URLs; bashy connect --gateway for each new entry passes with the fake gateway and browser (connect_gateway_test.go pattern).
