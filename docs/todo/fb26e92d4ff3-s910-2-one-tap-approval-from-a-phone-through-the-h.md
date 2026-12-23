---
id: fb26e92d4ff3
kind: task
title: S910.2 One-tap approval from a phone through the hub page, as the owner decided
seq: 4616
status: todo
priority: p1
created: 2026-12-16T03:35:57.014002Z
---

Backlog since 2026-12-23: waits for the design in Sprint 966 (5866b8bac32f); built in the sprint that follows it.

Triage 2026-12-23: stays in 910, last; needs a hosted release.

## Original text

Owner decision 2026-12-16, recorded in docs/design-remote-approval-security.md ('Decision on the default'): remote approval is ON by default for every kind of request, deploy included, through a confirmation page the hub serves, with a device signature over the outpost's own challenge that the outpost verifies, enrolment at the outpost, bashy's own summary, and a notice on every device. The owner weighed the known limit (a hub that is compromised together with a misleading pending request) and accepted it. The earlier conductor ruling on this card, that the hub cannot present a person-only decision and that an outpost-served https address is required, is stricter than the owner's decision and is withdrawn. Build: the outpost accepts a person-only answer whose WebAuthn origin is the hub's (listed by default in onetap-origins) when the challenge is its own, unexpired, unused, bound to the request and plan digest, the user-verified flag is set and the key was enrolled at the outpost; the first-use notice; the second-channel notice; off in one step from anywhere, on only at the outpost. The page itself is the hub's to serve: give its wire contract and a stand-in page for the tests; the hub change ships with a hub release.
