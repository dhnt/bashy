---
id: 652e4cadc516
kind: task
title: 'BLOCKER child: person-only decisions signed by the outpost service; every consumer enforces the signature'
seq: 4618
status: todo
priority: p0
created: 2026-12-16T04:01:29.807371Z
sprint: 910
sprint_id: 614fac95-0ab6-56c3-8c5d-0053e8a6a61e
sprint_title: 'One-tap approval for the person: on the machine now, from a phone next'
---

Required acceptance of blocker 5866b8bac32f (conductor 2026-12-16). The ask store (decision files) is writable by same-user agents, so a person-only decision is trusted only when signed by the outpost service key (separate principal, option A). Every consumer that redeems a person-only decision (approve wait/Resolve, confirm resume, gateway, deploy/release steps, steward) verifies that signature and refuses an unsigned or mis-signed one. Planning only until the dedicated sprint; no service/auth/install changes yet.
