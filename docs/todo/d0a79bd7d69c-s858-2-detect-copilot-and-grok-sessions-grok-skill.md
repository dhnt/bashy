---
id: d0a79bd7d69c
kind: feature
title: S858-2 detect copilot and grok sessions; grok skill root
seq: 4276
status: done
priority: p1
labels:
    - vendor-assistant
created: 2026-12-13T12:28:10.242164Z
assignee: codex-fe457f28
sprint: 858
sprint_id: 162a9582-14d0-59e9-a162-532f25fe9cbc
sprint_title: Copilot and Grok Build front doors; one word, vendor first
closed: 2026-12-14T12:18:23.814143Z
closed_by: codex-fe457f28
---

Problem: no recognition marker for either tool, so install-agent and skills cannot tell the session is running inside them.
Change: add markers to recognitionMarkers in yoke/pkg/fleet/detect.go (env vars verified against each vendor's current docs) and the .grok skill root in yoke/pkg/skills/export.go (.copilot exists).
Acceptance: unit tests for DetectTool with each marker; bashy skill export --tool grok writes the skill under the grok root in a temp dir. Producer (yoke) is pushed before the bashy pin.
