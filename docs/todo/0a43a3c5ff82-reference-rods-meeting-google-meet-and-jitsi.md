---
id: 0a43a3c5ff82
kind: feature
title: 'Reference rods, meeting: Google Meet and Jitsi'
seq: 4772
status: todo
priority: p1
created: 2026-12-17T20:58:26.47208Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: 'Apps bridge: one bashy:// reference, one bridge standard for outside apps, shared through taas'
depends:
    - 867eff48e8ca
points: 5
---

Proof of the standard, on parts that exist: Google Meet through the registered google tool, Jitsi as a URL, one existing feed adapter for im.link/im.send, Google Calendar and examples/calendar for calendar, notepad for note. Each passes bashy bridge check against a fake API; no real account. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-18 (plan corrections): the google tool has Calendar verbs and no Meet verb, so the Google Meet rod adds one; verify the route and its scope at the source. The reference rods register with bashy commands add and do not depend on toolbox, whose features are still tbd. notepad is bashy/examples/desk/notepad and has a CONTRACT.md: change that contract first, then the code, and run its judge. Sprint 919 story A8 (6c5ddbb761b0) also registers calendar: whichever lands first registers it, the other reuses it.

Changed 2026-12-18 (triage): this story now holds the meeting rods only, Google Meet and Jitsi, and is p1 because the acceptance case waits for it. The im, calendar and note rods moved to story e843e40e3681 with the same acceptance.
