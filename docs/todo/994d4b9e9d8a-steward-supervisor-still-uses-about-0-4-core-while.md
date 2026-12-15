---
id: 994d4b9e9d8a
kind: bug
title: steward supervisor still uses about 0.4 core while idle after Sprint 885 (was 1.5 to 2)
seq: 4500
status: todo
priority: p2
labels:
    - steward
reporter: claude-fable5.2
created: 2026-12-15T18:04:35.139722Z
parent: 6880b3fdb935
depth: 1
---

Measured 2026-12-15 on the dev box, build 8c45b64, steward seated as codex-gpt6.3-astra: 95 CPU seconds in a 240 second window, 5m13s of CPU in the first 7m40s. Before the Sprint 885 fix the same process held 145 to 210 percent. The inbox pass no longer fails and supervise exits 0. The session log still gets an llmbudget warning about every 2.5 seconds, which suggests a short timer that reloads budget or catalog data. Not root-caused.
