---
id: e6075245c566
kind: enhancement
title: S994.3 Distinguish prompt delivery, activity and blocked terminals
seq: 1798146198
status: todo
priority: p0
labels:
    - orchestration
created: 2026-12-28T10:01:34.973571Z
sprint: 994
sprint_id: db5390f0-6e40-5d4e-a0bb-8835971d019d
sprint_title: Agent workforce orchestration, supervision and collaboration gaps
---

Tracking only. See docs/research-agent-orchestration-2026-12.md recommendations 04,05,16 (Herdr). Depends on S994 stories 1.

Build on AgentPTY dialog handling and Sprint 951. Test an already idle pane, a manually launched supported agent, an active dialog and an unknown wrapper. Never count preexisting idle as a completed turn. Report evidence for queued, delivered and observed processing. Keep raw takeover in its existing scope.

Before delivery, link existing evidence and scope only remaining gaps. For bus, principal or Bashy front-door changes include the agent-identity judge (source, build, test) on a claimed gate lane and record candidate pins and assertions.
