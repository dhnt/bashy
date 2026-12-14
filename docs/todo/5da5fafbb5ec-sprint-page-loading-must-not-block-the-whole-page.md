---
id: 5da5fafbb5ec
kind: bug
title: 'Sprint page: loading must not block the whole page; live updates use SSE where the owner asked for WebSocket'
seq: 4352
status: todo
priority: p3
created: 2026-12-14T00:47:30.983978Z
---

Owner, 2026-12-13, while the sprint board sat on 'Loading sprint content' for several minutes: the change that was made uses SSE (the owner had requested WebSocket), and loading should not block the entire page.

Facts from that incident: the page (yoke pkg/webconsole/artifact/board.html, board.js) shows one page-wide loading state (bd-loading, main aria-busy) until the first collection arrives; the board data call returned 11 MB and took 5 s on the dev box even when healthy (steward dashboard --json --expand sprints); during the incident the host was starved by a separate defect (meet list --json, fixed in yoke 7422c20e), so the page never left the loading state.

Wanted: each section (Needs you, stats, sprints, runbooks, runs) appears as its own data arrives and shows its own loading or error state; a slow or failed section never hides the others. Decide the transport with the owner (WebSocket as requested, or keep SSE with a stated reason) before building. Consider the brief sprint data (sprint board --json --brief, 112 KB for open sprints) instead of the full board for the first paint. Browser tests run on the gate host.

Measured 2026-12-13 after the meet list fix, dev box healthy: the board collection (steward dashboard --json) takes 3 to 4 s and the collected document is 11 MB: todos 2.1 MB, rows 2.0 MB, panels 1.6 MB, sprints 1.5 MB (all 830 sprints, 801 of them done; continuity and its ref are 0.8 MB of that), utilization 0.7 MB, runs 0.4 MB. The owner then reported the page loaded but took very long. Not measured: what /api/sprint actually sends and how long the browser takes to parse and draw it (the routes need a signed-in session, which the agent session did not have); whether the slow load was the cold cache right after the service restart or every load. First step of the fix: time /api/sprint, /api/sprint/runbooks and the stream from a signed-in session, cold and warm, and record payload size and time to first paint. Candidates once measured: send open sprints first and done sprints on request; drop continuity from the overview.

Owner test, 2026-12-13, after a deliberate restart of the console service (cold cache): the first load of the sprint page took about 6 s by the owner's count; a reload right after was fast, as were loads before the restart. That matches one board collection (3 to 4 s measured) on the request path plus drawing. So: the minutes-long stall earlier that day was the starved host (meet list defect, fixed), not the page; the page's own cost is a cold start of about 6 s behind a page-wide loading state. Smallest fix to consider first: collect the board when the service starts, so the first visitor gets the cached board, and keep the page shell visible while the first collection runs. Priority lowered to p2 on this evidence; the SSE versus WebSocket question still needs the owner's decision.

Cold start fixed, 2026-12-13 (yoke a62b82b1, in bashy main from 13d7eb2a): the console collects the board in the background when it starts; a request that arrives during that collection shares it. Tests cover the shared collection, a failed warm-up and a cancelled request. Owner confirmed on the dev box after a service restart: the first load is fast. Owner decision the same day: keep SSE, no WebSocket. Still open at p3: per-section loading and error states, so a slow section never hides the others.
