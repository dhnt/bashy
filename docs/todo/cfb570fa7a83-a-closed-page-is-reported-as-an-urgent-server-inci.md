---
id: cfb570fa7a83
kind: bug
title: A closed page is reported as an urgent server incident (context canceled)
seq: 5228
status: todo
priority: p1
labels:
    - app
reporter: claude-44adbcd5
created: 2026-12-24T19:32:04.937682Z
---

2026-12-24, apps console: a request to the Tasks app ended while its server was starting (shaped app server unreachable: context canceled). The app was healthy a few seconds later (200 in about 1 s). The console filed a p0 incident and an urgent approval request for it. A request the viewer cancelled is not an incident: do not file it. Belongs with 8b2f9be8 (noise of triage reports).
