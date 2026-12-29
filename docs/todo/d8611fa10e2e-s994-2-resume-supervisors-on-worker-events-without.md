---
id: d8611fa10e2e
kind: enhancement
title: S994.2 Resume supervisors on worker events without wake loops
seq: 1798146197
status: todo
priority: p0
labels:
    - orchestration
created: 2026-12-28T10:01:32.608209Z
sprint: 994
sprint_id: db5390f0-6e40-5d4e-a0bb-8835971d019d
sprint_title: Agent workforce orchestration, supervision and collaboration gaps
---

Tracking only. See docs/research-agent-orchestration-2026-12.md recommendations 02,03 (Paseo, Orca). Depends on S994 stories 1.

Extend bus subscriptions only where the existing reviewer, stall and budget wakes (0230db638047, f3372a2d8603, a0fcfbfda348) fall short. A dormant managed parent receives a completion, blocker or answer once after reconnect. Duplicate or reciprocal notifications cannot trigger a loop. Show pending delivery for clients that cannot wake.

Before delivery, link existing evidence and scope only remaining gaps. For bus, principal or Bashy front-door changes include the agent-identity judge (source, build, test) on a claimed gate lane and record candidate pins and assertions.
