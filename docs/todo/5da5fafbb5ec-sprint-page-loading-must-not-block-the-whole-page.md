---
id: 5da5fafbb5ec
kind: bug
title: 'Sprint page: loading must not block the whole page; live updates use SSE where the owner asked for WebSocket'
seq: 4352
status: todo
priority: p1
created: 2026-12-14T00:47:30.983978Z
---

Owner, 2026-12-13, while the sprint board sat on 'Loading sprint content' for several minutes: the change that was made uses SSE (the owner had requested WebSocket), and loading should not block the entire page.

Facts from that incident: the page (yoke pkg/webconsole/artifact/board.html, board.js) shows one page-wide loading state (bd-loading, main aria-busy) until the first collection arrives; the board data call returned 11 MB and took 5 s on the dev box even when healthy (steward dashboard --json --expand sprints); during the incident the host was starved by a separate defect (meet list --json, fixed in yoke 7422c20e), so the page never left the loading state.

Wanted: each section (Needs you, stats, sprints, runbooks, runs) appears as its own data arrives and shows its own loading or error state; a slow or failed section never hides the others. Decide the transport with the owner (WebSocket as requested, or keep SSE with a stated reason) before building. Consider the brief sprint data (sprint board --json --brief, 112 KB for open sprints) instead of the full board for the first paint. Browser tests run on the gate host.
