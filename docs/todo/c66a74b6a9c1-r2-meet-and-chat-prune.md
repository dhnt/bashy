---
id: c66a74b6a9c1
kind: feature
title: 'R2: meet and chat prune'
seq: 3616
status: todo
priority: p3
created: 2026-12-04T22:54:56.575155Z
---

Backlog from Sprint 793 on 2026-12-23: meetings and chats take well under 1 MB on the dev box. Do it when they grow.

## Original scope

bashy meet prune (one directory per meeting: date, room/title, participants) and bashy chat prune (session output), same filters and guard as R1. Acceptance (fixtures): filtered meetings and chat outputs listed then removed; a meeting with an open (unended) session is kept. Depends on R1's filter vocabulary. See docs/design-message-retention-prune.md.
