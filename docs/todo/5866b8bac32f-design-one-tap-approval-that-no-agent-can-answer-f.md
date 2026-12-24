---
id: 5866b8bac32f
kind: task
title: 'Design: one-tap approval that no agent can answer for the person'
seq: 4617
status: done
priority: p1
created: 2026-12-16T04:00:33.119825Z
assignee: codex-gpt6.3-astra
sprint: 966
sprint_id: 16cd67a7-21f4-58b2-961c-ffeac20579fb
sprint_title: Easy first connection, and a safe design for one-tap approval
depends:
    - 652e4cadc516
points: 3
closed: 2026-12-24T04:21:26.707852Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T04:15:16.269418Z
---

MVP scope (2026-12-23, Sprint 966):

DESIGN ONLY, no code. One short document, starting from docs/design-remote-approval-security.md: how a person answers a reserved approval (deploy, money, access) with one tap on the machine and from a phone, when agents run as the same user. It settles, for the owner to approve: which part holds the key; whether an agent may ever deny (0a89845a96c7) or be allowed by the owner to approve (b8e5ddbe8579); what the paid-work demo uses instead if not; what happens where the machine cannot ask the person. It ends with the smallest build in order and its size. Reviewed by a different vendor's agent.

Triage 2026-12-23: stays in 910 and comes FIRST: the design decision everything else in this sprint waits for. It is a large change with its own plan.

## Original text

Blocks person-only one-tap on every route (6571a4450693). Codex P0 on ec278eb2: same-user agents can hold a board session and self-prove a new key; device registry, origin list, nonces and ask decisions are same-user writable. Conductor ruled out a board password. Design for review: /private/tmp/s898-review/design-trusted-presence.md (option A recommended, B attestation as strengthener; service-signed person-only decisions to close the ask-store limit). Enrolment is fail-closed at yoke s898-onetap 40a3614d. Mass-change rule: needs its own sprint and plan before implementation.
