---
id: e843e40e3681
kind: feature
title: 'Reference rods, other categories: one im adapter, calendar, note'
seq: 4801
status: todo
priority: p2
created: 2026-12-18T18:10:38.154147Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: 'Apps bridge: one bashy:// reference, one bridge standard for outside apps, shared through taas'
depends:
    - 867eff48e8ca
points: 5
---

Split from story 0a43a3c5ff82 at triage, 2026-12-18: that story keeps the meeting rods, which the sprint's acceptance case waits for; these three categories prove the standard is general and can be built beside it. No new scope: the acceptance is the parent's. One existing feed adapter for im.link and im.send (outgoing only), Google Calendar and examples/calendar for calendar, bashy/examples/desk/notepad for note. Each passes bashy bridge check against a fake; no real account. The rods register with bashy commands add and do not depend on toolbox. notepad has a CONTRACT.md: change that contract first, then the code, and run its judge. Sprint 919 story A8 (6c5ddbb761b0) also registers calendar: whichever lands first registers it, the other reuses it. Plan: docs/plan-apps-bridge-and-bashy-uri.md.
