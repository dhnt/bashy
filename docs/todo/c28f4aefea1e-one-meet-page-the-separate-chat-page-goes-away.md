---
id: c28f4aefea1e
kind: enhancement
title: One Meet page; the separate chat page goes away
seq: 1798146241
status: todo
priority: p2
labels:
    - today
created: 2026-12-29T08:58:10.591246Z
---

Owner, 2026-12-29: one implementation, the room. With one person and their assistant it looks like an AI tool: no participant list, no @. This replaces the earlier idea of making two pages look alike (one header, one writing box, one agent list, the word Terminal everywhere, JSON on both).

Plan: docs/plan-meet-one-room.md, step 2. Start with a short comparison of yoke pkg/webconsole/artifact/today_chat.js and pkg/meet/web and choose the base. Contract first: shapeware/today-chat. bashy chat stays as the command and the engine.
Accept: everything the Today chat does works on the one page (terminal, unsent words, phone, starting a session, links from Sprint and Team); its contract checks pass against it; only then is the old page removed; screenshots are shown to the owner before it ships.
