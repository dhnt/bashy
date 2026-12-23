---
id: 0a43a3c5ff82
kind: feature
title: google meet-create returns a Google Meet link
seq: 4772
status: done
priority: p1
created: 2026-12-17T20:58:26.47208Z
assignee: codex-gpt6.3-astra
sprint: 963
sprint_id: 9b179893-e687-5075-be6e-aa6927bd7eab
sprint_title: 'Name it, call it, find it: bashy:// references, one-request Google Meet, agents findable by name'
points: 2
closed: 2026-12-23T19:35:12.767468Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T19:35:12.164398Z
---

Add meet-create to the registered google tool (bashy/examples/google/google.bsh), beside calendar-create: insert a Calendar event with a conference request and return its Google Meet link as JSON. Re-read the event when the link is still pending, within a bounded wait. Support dry_run. Add no attendees, so Google sends no mail.
Before coding, confirm at Google's documentation that the Calendar events scope the tool already asks for is enough.
Verify: test_e2e_loopback.py with its fake API: link returned, link pending then ready, link never ready (error names the fix), dry run.
Not in this story: Jitsi, the bridge contract, bridge check.

Plan: docs/sprint-963-master-execution-plan.md.

## Original scope (kept as a record; replaced by the text above on 2026-12-23)

Proof of the standard, on parts that exist: Google Meet through the registered google tool, Jitsi as a URL, one existing feed adapter for im.link/im.send, Google Calendar and examples/calendar for calendar, notepad for note. Each passes bashy bridge check against a fake API; no real account. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-18 (plan corrections): the google tool has Calendar verbs and no Meet verb, so the Google Meet rod adds one; verify the route and its scope at the source. The reference rods register with bashy commands add and do not depend on toolbox, whose features are still tbd. notepad is bashy/examples/desk/notepad and has a CONTRACT.md: change that contract first, then the code, and run its judge. Sprint 919 story A8 (6c5ddbb761b0) also registers calendar: whichever lands first registers it, the other reuses it.

Changed 2026-12-18 (triage): this story now holds the meeting rods only, Google Meet and Jitsi, and is p1 because the acceptance case waits for it. The im, calendar and note rods moved to story e843e40e3681 with the same acceptance.
