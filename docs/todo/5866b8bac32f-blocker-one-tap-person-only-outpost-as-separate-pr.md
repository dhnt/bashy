---
id: 5866b8bac32f
kind: task
title: 'BLOCKER one-tap person-only: outpost as separate principal owning the authority store + OS consent prompt (option A, dedicated planning sprint)'
seq: 4617
status: todo
priority: p0
created: 2026-12-16T04:00:33.119825Z
sprint: 910
sprint_id: 614fac95-0ab6-56c3-8c5d-0053e8a6a61e
sprint_title: 'One-tap approval for the person: on the machine now, from a phone next'
depends:
    - 652e4cadc516
---

Blocks person-only one-tap on every route (6571a4450693). Codex P0 on ec278eb2: same-user agents can hold a board session and self-prove a new key; device registry, origin list, nonces and ask decisions are same-user writable. Conductor ruled out a board password. Design for review: /private/tmp/s898-review/design-trusted-presence.md (option A recommended, B attestation as strengthener; service-signed person-only decisions to close the ask-store limit). Enrolment is fail-closed at yoke s898-onetap 40a3614d. Mass-change rule: needs its own sprint and plan before implementation.
