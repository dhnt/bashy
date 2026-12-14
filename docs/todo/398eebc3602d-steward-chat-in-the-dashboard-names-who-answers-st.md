---
id: 398eebc3602d
kind: feature
title: 'Steward chat in the dashboard: names who answers, steers an open session, local speak-to-type'
seq: 4447
status: done
priority: p2
labels:
    - steward
    - dashboard
created: 2026-12-14T22:07:16.000335Z
assignee: codex-50458491
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
closed: 2026-12-14T23:36:15.635099Z
closed_by: claude-fable5.2
---

Order: fifth. Repos: yoke (`pkg/webconsole`, `pkg/meet/web`), bashy if a verb is needed.

Owner, 2026-12-14: the chat stays at the bottom, with voice (new). Scope chosen: speak to type, on this machine.
- Dock: reuse the meet Steward chat (`pkg/meet/web/src/StewardApp.tsx`, the thread the tray's Steward item opens) through the `/meet` mount, as a collapsible bottom panel of `/dash/` with the unread inbox count. It is the existing conversation, not a second one. With a session's console drawer open, the box steers that session and says so; otherwise it talks to the steward.
- Speak to type: a microphone button records in the page and posts the audio to a new local endpoint `POST /api/voice/transcribe`. The text lands in the chat box for review; the person sends it. Replies stay text.
- On this machine only: the endpoint runs the registered command that `provides: transcribe` (today `transcribe-whisperx`, a Bash# skill-script needing `uv` and `ffmpeg`). Audio never leaves the host. With no provider, the button is disabled and shows the command that installs one.
- CLI for agents: `bashy transcribe FILE [--json]` resolving the same route, so the page and an agent call one thing; if the provider route already resolves by that name, add no verb.

Not included (backlog): spoken replies, hands-free conversation.

Acceptance: endpoint tests with a fake provider command: text returned, a missing provider names its fix, owner-only, size cap; the dock renders with meet down and says how to start it.

Added by the supervisor 2026-12-14 (owner): this chat is the person's primary interface. It reaches the main agent, which is the steward's backing agent acting as supervisor (skill `supervisor`): it reviews and trims a sprint, hands it to a manager session with itself as reviewer, reviews the delivery and reports once. The dock names who answers (seat holder, tool, model). No new chat and no new agent.
Acceptance adds, sandbox e2e with fake agents and a stand-in person: a message in the dock asking to run a backlog sprint ends with a handoff recorded on the card with a reviewer, and the route on the page shows it.

OWNER DECISION 2026-12-14, overrides the text above where they differ: the dashboard is part of the Steward UI. There is no separate /dash/ page and no new tray item. The window the tray Steward item opens (the meet Steward app, yoke pkg/meet/web/src/StewardApp.tsx) is the dashboard: the car layout (ignition and gear, gauges, warning lights), the mini sprint view, the vendors table and the sessions list sit above the existing Steward chat, which stays at the bottom. So there is no docking work: the chat is already in that window. What remains here: the chat names who answers; with a session console drawer open the box steers that session and says so; speak to type; the sandbox run where a chat request ends in a handoff; the unread inbox count.

First gate run: the real private DM delivered the prompt to planner, then sprint start correctly refused its unregistered name. The webconsole TestMain overrides BASHY_FLEET_DIR, hiding the sandbox roster under HOME. Set the sandbox fleet directory explicitly. Meet-down passed 0.52s. The new composer sent the correct steer frame, but the next attachment timed out with the previous drawer still open at the short default viewport. Check layout and center controls in the scroll region.
