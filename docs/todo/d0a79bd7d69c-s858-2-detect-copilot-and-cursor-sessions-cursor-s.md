---
id: d0a79bd7d69c
kind: feature
title: S858-2 detect copilot and cursor sessions; cursor skill root
seq: 4276
status: todo
priority: p1
labels:
    - vendor-assistant
created: 2026-12-13T12:28:10.242164Z
sprint: 858
sprint_id: 162a9582-14d0-59e9-a162-532f25fe9cbc
sprint_title: Copilot and Cursor/Grok front doors; one word, vendor first
---

Problem: no recognition marker for either tool, so install-agent and skills cannot tell the session is running inside them.
Change: add markers to recognitionMarkers in yoke/pkg/fleet/detect.go (env vars verified against each vendor's current docs) and the .cursor skill root in yoke/pkg/skills/export.go (.copilot exists).
Acceptance: unit tests for DetectTool with each marker; bashy skill export --tool cursor writes the skill under the cursor root in a temp dir. Producer (yoke) is pushed before the bashy pin.
