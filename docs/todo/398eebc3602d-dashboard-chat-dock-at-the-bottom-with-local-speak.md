---
id: 398eebc3602d
kind: feature
title: Dashboard chat dock at the bottom with local speak-to-type
seq: 4447
status: todo
priority: p2
labels:
    - steward
    - dashboard
created: 2026-12-14T22:07:16.000335Z
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
---

Order: fifth. Repos: yoke (`pkg/webconsole`, `pkg/meet/web`), bashy if a verb is needed.

Owner, 2026-12-14: the chat stays at the bottom, with voice (new). Scope chosen: speak to type, on this machine.
- Dock: reuse the meet Steward chat (`pkg/meet/web/src/StewardApp.tsx`, the thread the tray's Steward item opens) through the `/meet` mount, as a collapsible bottom panel of `/dash/` with the unread inbox count. It is the existing conversation, not a second one. With a session's console drawer open, the box steers that session and says so; otherwise it talks to the steward.
- Speak to type: a microphone button records in the page and posts the audio to a new local endpoint `POST /api/voice/transcribe`. The text lands in the chat box for review; the person sends it. Replies stay text.
- On this machine only: the endpoint runs the registered command that `provides: transcribe` (today `transcribe-whisperx`, a Bash# skill-script needing `uv` and `ffmpeg`). Audio never leaves the host. With no provider, the button is disabled and shows the command that installs one.
- CLI for agents: `bashy transcribe FILE [--json]` resolving the same route, so the page and an agent call one thing; if the provider route already resolves by that name, add no verb.

Not included (backlog): spoken replies, hands-free conversation.

Acceptance: endpoint tests with a fake provider command: text returned, a missing provider names its fix, owner-only, size cap; the dock renders with meet down and says how to start it.
