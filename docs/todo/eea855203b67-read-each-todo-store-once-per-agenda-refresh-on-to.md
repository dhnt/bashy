---
id: eea855203b67
kind: bug
title: Read each todo store once per agenda refresh on Today
seq: 1798146090
status: done
priority: p1
created: 2026-12-26T17:36:44.3309Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T20:00:28.032544Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T18:16:56.12122Z
---

One signed-in visible Today tab with a fixed feed, 27 open sprints and 2979 repository todos. Over 120 seconds e0f1a765 used 29.91 server CPU seconds and 59704872 used 28.83. Both completed 8 overview calls (4/minute). Today loadNeeds polls on load, visibility return and every 15 seconds even while streaming. The 5-second agenda cache misses between polls. Sampled handleBoardOverview -> boardSnapshot -> agendaRecord -> AgendaJSON -> collectAgenda -> todo.List -> issue.Store.List. The checkout is scanned once initially and once per open sprint because sprintStoryRoots includes the current checkout and seen filters only after listing. This reads and parses 83412 Markdown files per miss before other stores. Deduplicate reads within one collection, preserve ordering, host and shared-root filtering, and verify 28 to 1 scans plus unchanged output. Repeat Today judge and check live CPU after the next authorized swap.

Post-fix profile on the private candidate. Eight GETs, 15 seconds apart, fell from 68.26 to 17.93 server CPU seconds over 120 seconds. The one-repository fixture used 3.49. A separate sampled live GET returned 200 in 1.35 seconds using 1.98 server CPU seconds. The profile shows both collectAgendaWithList → todo.List → issue.Store.List → issue.Parse and the independent board.todoSource.Load collector. Each agenda store is now read once per miss. The live board has 27 open sprints spanning 14 distinct tracked roots, 11 with todo directories and 19001 Markdown items, versus a single checkout with 2979 in the fixture. The fixture also copied the host todo store (654 items at profiling), so host size does not explain the difference. The 30-second board refresh adds intermittent work, separate from the 5-second agenda cache. The server was idle just before the sample. No simultaneous tab poll was needed to reproduce this cost. Further optimization requires preserving visibility and freshness across separate stores. Follow-up 81b6e341b8c9.
