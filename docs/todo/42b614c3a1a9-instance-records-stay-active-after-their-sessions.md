---
id: 42b614c3a1a9
kind: bug
title: Instance records stay active after their sessions are gone, until a family is over its cap
seq: 4871
status: todo
priority: p1
labels:
    - workflow
created: 2026-12-19T01:38:28.31345Z
---

Found 2026-12-18. 'bashy instance list' shows 104 active instances on the dev box, 19 of them for codex-gpt6-sol, while no codex session for that model was running. The family cap is 8, so a fresh instance cannot be opened and anything that needs one fails (see the sprint review todo). weaveReconcileRunInstances retires a finished run's instance; nothing retires the rest. Root cause of the leak not yet identified: which launch paths open an instance and never retire it. Classify before fixing.
