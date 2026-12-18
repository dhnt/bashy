---
id: 1c0bf9e17a49
kind: feature
title: bashy:// links render in pages, cards and team spaces
seq: 4769
status: todo
priority: p2
created: 2026-12-17T20:58:10.470399Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: 'Apps bridge: one bashy:// reference, one bridge standard for outside apps, shared through taas'
depends:
    - bc41aabac29a
points: 3
---

Pages, cards and team spaces render both spellings of a bashy:// reference as links; the surface expands a short form with its own owner (plan rule 2). Verify: one end-to-end case in a sandbox where a URI in a room, on a card and in a team space opens the same record through bashy open. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Changed 2026-12-18 (owner): this story was 'launches from anywhere' and also held the desktop scheme handler and the https twin. Those two moved to follow-up todos for the release train, because neither can be proven in a sandbox and the sprint's acceptance does not need them. Starting a host app from bashy is the launch role story in this sprint.

Added 2026-12-18 (plan corrections): touches the front door: include the agent-identity judge.

Triage 2026-12-18: one function turns a reference into a link and the three surfaces call it (yoke/pkg/social/links.go and profilepage, bashy/examples/team-space, the room card); no second copy.
