---
id: 7a647c9cdc7f
kind: feature
title: Upcoming calls in today, and meeting notes brought back into the room as data
seq: 4774
status: todo
priority: p3
created: 2026-12-17T20:58:27.584708Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: 'Apps bridge: one bashy:// reference, one bridge standard for outside apps, shared through taas'
depends:
    - 0a43a3c5ff82
    - e843e40e3681
points: 5
---

today lists upcoming calls from every app through calendar.list (counts and links). meeting.notes pulls the app's transcript or summary into the meet room as events with their origin, never executed; where the app gives none, the person's own recording goes through record and transcribe. Verify: sandbox end-to-end with a fake calendar and a fake transcript. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-18 (plan corrections): notes enter the room as events, which touches pkg/bus: include the agent-identity judge. today has a contract (bashy/examples/today/contract.bsh): change it first. This story is p3 and is the first to leave the sprint if the budget is short; the sprint's acceptance does not depend on it.
