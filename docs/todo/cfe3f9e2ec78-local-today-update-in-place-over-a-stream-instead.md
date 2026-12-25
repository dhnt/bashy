---
id: cfe3f9e2ec78
kind: bug
title: 'Local Today: update in place over a stream instead of reloading the left side'
seq: 1798146056
status: todo
priority: p1
labels:
    - today
created: 2026-12-25T20:34:39.121617Z
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Today: a steady page, live updates, and chat on the hosted page for every owner'
---

Owner, 2026-12-25: the local version keeps refreshing the content on the left; use a streaming protocol such as SSE or a socket.

Root cause (read in the code and measured the same day): yoke pkg/webconsole/artifact/today.js polls every 15 s, and when recordDigest differs it sets frame.srcdoc again, which reloads the whole left frame. recordDigest leaves out generated_at and last_seen but not stats, the 'N agents live, N sprints running' line, which changes all the time: two reads 12 s apart differed only in generated_at and stats.

Wanted: 1) stats is not content: it updates its own line only (small fix, first commit, red test first). 2) Server-sent events for Today, reusing the way the board does it (panel_board_stream.go: a snapshot, then keyed differences, heartbeat, same gate as the polled read); a socket is not needed, the page only receives. 3) The page changes only the rows named in a difference; the shaped page inside the frame gets the new data through the existing bridge and is not reloaded. A shaped page that cannot take updates keeps its old content and offers 'New items, show'. 4) If the stream drops, reconnect, and poll only until it is back. One collector for all open pages, so more tabs do not start more processes (see 94a12526cbde).

Test: headless browser, page scrolled, 10 changes of stats and 1 changed row: 0 frame loads, the row changed, scroll and focus kept.
