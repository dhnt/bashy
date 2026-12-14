---
id: 0406b41f476b
kind: enhancement
title: 'starter apps: follower and member lists joined to contacts and circles'
seq: 4401
status: todo
priority: p3
labels:
    - social
created: 2026-12-14T15:55:00.970953Z
---

Found by the 2026-12-14 survey, docs/research-social-agentic-experience.md. Backlog; not part of Sprint 866.
artisan, professional, storefront and club each keep their own follower or member list in the app data dir, apart from contacts and hub circles. A generic fix in the shapeware layer, not per app: an app's followers are contacts with a relationship to that app.
