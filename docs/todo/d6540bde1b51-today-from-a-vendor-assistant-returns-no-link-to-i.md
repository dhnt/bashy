---
id: d6540bde1b51
kind: bug
title: today from a vendor assistant returns no link to its own view; dots gets the all-apps link
seq: 4759
status: todo
priority: p1
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-17T16:49:00.001408Z
sprint: 1010
sprint_id: 58ccd4b6-b2a6-5b84-b74c-de564c814745
sprint_title: The everyday path works from the person's own AI assistant
---

Found by Sprint 916 R2, 2026-12-17, from dots in the browser, row V1. Asked to show today as a view, dots called the today tool, got the data as text, and reported no card and no direct link to today: the only link returned was the all-apps page. For sprint and meet, app_open returned a direct link to the app on the host. Wanted: the today result ends with the link to the today view, as sprint and meet do. Related: story 6ccf9ceea2d0. Record: docs/sprint-916-remote-steering-record.md.
