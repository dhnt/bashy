---
id: 1b62428217e7
kind: bug
title: Needs you is calm when nothing waits for the person
seq: 1798146240
status: done
priority: p1
labels:
    - today
created: 2026-12-29T08:58:10.270479Z
assignee: claude-opus5.6
sprint: 999
sprint_id: 511dd2e7-adb5-572a-8fb3-2d5b9600fcf4
sprint_title: Today chat fixes and the Team page
closed: 2026-12-29T16:32:01.425113Z
closed_by: claude-opus5.6
---

Owner, 2026-12-29: with nothing to do the box still shows red. That misleads and distracts.
Cause: bashy-needs in yoke pkg/webconsole/artifact/stats.js takes its colour and its word from the severity of the whole agenda, also when no request waits for the person. So it can say 'urgent' beside 0.
Change: with no open request the box is green and says "clear", whatever the agenda says. The agenda line stays readable as small text. With an open request nothing changes: red only when at least one waits. (Owner, 2026-12-29.)
Accept: 0 requests and a red agenda show the green box; 1 request shows the colour and the word as before. A browser test covers both.
