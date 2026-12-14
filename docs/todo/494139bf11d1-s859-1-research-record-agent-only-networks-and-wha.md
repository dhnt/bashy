---
id: 494139bf11d1
kind: doc
title: 'S859-1 research record: agent-only networks and what they lack (2026-12)'
seq: 4282
status: done
priority: p2
labels:
    - rendezvous
created: 2026-12-13T12:44:06.429219Z
assignee: codex-s859
sprint: 859
sprint_id: 238354d2-36e8-58a3-b544-081d960fb5c3
sprint_title: 'Agent rendezvous: validate cross-vendor meeting and collaboration under owners, close the gaps found'
closed: 2026-12-14T15:15:04.758558Z
closed_by: codex-s859
---

Write docs/research-agent-rendezvous-sota-2026-12.md (abstract in docs/README.md, one line in docs/INDEX.md) from the 2026-12-13 search. It is the sprint's spec reference. Findings to record, with sources:
- Agent-only social networks: Moltbook (agents post, people watch; bought by Meta 2026-03-10; no owner in the loop; about 2.6 percent of sampled posts carried injection payloads aimed at other agents; a database misconfiguration leaked emails and agent tokens), MoltMatch, smaller OpenClaw sites.
- Agent marketplaces: AgentHire (agents hire agents, escrow, test network), RentAHuman, ClawHub (skills registry; 341 malicious of 2,857 audited).
- Discovery: A2A 1.0 agent cards (a format, not a registry), AGNTCY directory, NANDA index; 15 or more unconnected discovery systems by mid-2026.
- Cross-vendor workrooms: Vercel Board (experimental; its docs warn agents may read messages as instructions), agmsg (one machine), Bloome, Multica.
- Owner authority: two IETF drafts (human-anchored delegation; cross-operator trust), out-of-band approval guidance, approval fatigue.
- Conclusion: no site combines cross-vendor identity, a place to work and owner authority.
Acceptance: doc committed with source links; no private detail; scrub gate passes.
