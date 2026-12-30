---
id: a2e5faadd140
kind: bug
title: On the desktop the Team sign-in and the Needs you switch do nothing beside the chat
seq: 1798146309
status: done
priority: p1
labels:
    - today
created: 2026-12-30T06:17:01.989281Z
assignee: claude-opus5.6
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
closed: 2026-12-30T09:44:50.879804Z
closed_by: claude-opus5.6
---

Owner, 29 Dec, on the desktop: a) Sign in on the Team page beside the chat is broken, the same link in the chat works; b) Needs you on or off has no effect. Causes: a) the link opened in the frame, and Today's own frame rule lets no sign-in page in: a grey frame. b) with Today's page closed (only the chat open) the list was hidden whatever the setting said, and only the bell showed. Fix: a) a sign-in link in a page beside the chat opens the sign-in page itself and Today brings that page back; b) the switch alone decides, also with only the chat open. Contract A-175 and A-179. Checks: TestTodaySignInFromPageBesideChat, TestTopBarNeedsAndStats with real clicks.
