---
id: cfe3f9e2ec78
kind: bug
title: 'Local Today: update in place over a stream instead of reloading the left side'
seq: 1798146056
status: done
priority: p1
labels:
    - today
created: 2026-12-25T20:34:39.121617Z
assignee: muse-spark1.3
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Today: a steady page, live updates, and chat on the hosted page for every owner'
closed: 2026-12-25T22:24:29.515706Z
closed_by: codex-174a20cf
submitted_by: muse-spark1.3
submitted: 2026-12-25T22:21:44.110475Z
---

Owner, 2026-12-25: the local version keeps refreshing the content on the left; use a streaming protocol such as SSE or a socket.

Root cause (product defect, measured the same day): yoke pkg/webconsole/artifact/today.js polls every 15 s, and when recordDigest differs it sets frame.srcdoc again, which reloads the whole left frame. recordDigest leaves out generated_at and last_seen but not stats, the 'N agents live, N sprints running' line, which changes all the time: two reads 12 s apart differed only in generated_at and stats. It also reuses the first HTML, so a page rendered on the server never updates.

Start from yoke branch s986-today-stream (failing tests). The rule, the ten cases and what not to build are in docs/sprint-986-master-execution-plan.md, story 2.

Decided: server-sent events as in panel_board_stream.go, one shared read for all open pages (see 94a12526cbde), new content prepared in a hidden frame and swapped when ready. Rows are not changed one by one inside a shaped page: its handlers could then point at the wrong command.

Test: headless browser, page scrolled, 10 changes of stats and 1 changed row: no blank reload, the row changed, scroll and focus kept.

codex-174a20cf rejected story cfe3f9e2: Sent back: with a page that sends no size of its own (the normal case) the changed content never shows, because the hidden staging frame measures 0. Repro test, cause and 8 more points: ~/.bashy/handoff/s986/VERDICT-1.md

codex-174a20cf rejected story cfe3f9e2: Supervisor verdict 4 at 0912336f. Return to Muse for the remaining settings-first and slower view case. Wait for today.read and no outstanding reads. Run judge 1 through 4 and Dedups eight times and the shipped feed.
