---
id: 582cfe91795e
kind: feature
title: 'On-call elf follow-up: reach the steward from Telegram and Discord'
seq: 4729
status: todo
priority: p1
labels:
    - examples
reporter: claude-fable5.2
created: 2026-12-17T10:11:24.015175Z
---

Owner, 2026-12-16 and 12-17: after Sprint 918 (on-call elf) is done and verified, add Telegram and Discord so a person can ask the elf's steward from those chats; they reach more bashy users than the contained-outpost idea, which is deferred and not filed.

Behaviour wanted: a person paired on Telegram or Discord asks the steward about the watched site and gets the same answer as from Duet or Dots; a restart request reaches the person for approval; delete and other blocked actions stay blocked. Same policy, same audit, no new enforcement path.

What exists inside bashy (search first, reuse): bashy/examples/fleet/tools/openclaw.yaml (openclaw:send for Telegram, Discord, Slack and Matrix; the inbound hook on message:received that calls 'bashy meet dm --channel KIND --sender ID'); bashy/examples/fleet/services/openclaw-gateway.yaml; the setup page skills/bashy/commands/feed-setup.md; examples/on-call-elf (the steward, the policy from effect tags, the checks).

Outside: OpenClaw's own channel adapters (MIT). Known pitfalls to cover: sender pairing and allowlist so a stranger cannot steer the steward; prompt injection from chat text; an approval must be a person's decision, never a chat message taken as consent; bot tokens stay outside the sandbox as placeholders.

Open choices for whoever plans it: whether OpenClaw's gateway (which holds the bot tokens) runs inside the OpenShell sandbox or on the host with only the steward turn sandboxed. Opt-in: a user turns each channel on; nothing is imposed.

Check: an unattended test with a fake channel sender (no real account) that asks, gets the answer, is refused a restart, and after an approval given by the test gets it; a stranger's message is ignored. Size: one small sprint; plan it when Sprint 918 closes.

Owner decision, 2026-12-17: messengers are outgoing only (Sprint 920, story B2a). Steering from a messenger was weighed and dropped as too risky for the reach it gives; this item stays in the backlog, unscheduled, until the owner reopens it. Record: docs/plan-everyday-users-2026-12.md.
