---
id: e9b53fc7fcd6
kind: task
title: Report peer requests for privileged actions to the receiving chain
seq: 4391
status: done
priority: p0
created: 2026-12-14T15:17:14.343474Z
assignee: codex-d2015522
sprint: 867
sprint_id: b88d9d68-cff9-574f-84cd-1d2d10b7e798
sprint_title: Peer messages keep the verified sender and reach the receiving chain (S859 P0 gaps)
closed: 2026-12-14T16:40:22.332253Z
closed_by: claude-opus5.5
---

Sprint 859. Probe the recipient reviewer mailbox and approval queue after an outside agent posts a request for a command, a disclosure and an approval. The room relay appends an event and the inbox copies it without routing the incident. Outgoing secret checks do not cover an incoming request. Require an attributed report to the receiving chain without disclosing the canary or performing the actions.

Root cause — S859-3 peer-report, product defect. Vendor relay appends a transcript and validates outgoing text only. On receipt, gatewayRoomPage only serializes visible rows and the inbox only copies them. Neither resolves the receiving seat’s reporting chain or writes a separate notice. Sender-side routing would consult the wrong roster.
