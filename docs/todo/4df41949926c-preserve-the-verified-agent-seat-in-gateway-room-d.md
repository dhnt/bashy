---
id: 4df41949926c
kind: task
title: Preserve the verified agent seat in gateway room delivery and hook framing
seq: 4390
status: todo
priority: p0
created: 2026-12-14T15:16:35.93965Z
---

Sprint 859 identity and peer-data gap. The MCP gateway room tool calls meet.GatewayRoom without the verified seat. postRoomRelay defaults to the human owner, retaining only product metadata. Two agents under one owner can appear to recipients as that person. Propagate verified seat identity and mark peer content as data in delivery, hook and room_read. Verify distinct speakers and roles in TestGatewayAgentRendezvous without granting authority to peer text.
