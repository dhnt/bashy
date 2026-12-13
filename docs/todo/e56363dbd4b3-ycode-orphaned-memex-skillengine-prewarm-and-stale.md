---
id: e56363dbd4b3
kind: task
title: 'ycode: orphaned memex/skillengine/prewarm and stale docs/autonomous-loop.md (survey finding)'
seq: 4216
status: todo
priority: p3
labels:
    - feedback
created: 2026-12-13T03:21:38.030616Z
---

Found by the self-improvement survey (docs/survey-self-improving-bashy.md): ycode/pkg/memex and ycode/internal/runtime/skillengine have no callers outside their packages, prompt.Prewarm (internal/runtime/prompt/prewarm.go) has no callers, and ycode/docs/autonomous-loop.md describes ralph/mesh/autoloop/training packages no longer in internal/. Decide per item: delete, or wire into the bashy kb/skill path. Not a mass change; one small story once decided.
