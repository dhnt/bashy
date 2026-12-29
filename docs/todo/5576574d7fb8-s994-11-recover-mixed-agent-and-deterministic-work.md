---
id: 5576574d7fb8
kind: enhancement
title: S994.11 Recover mixed agent and deterministic workflows after interruption
seq: 1798146206
status: todo
priority: p1
labels:
    - orchestration
created: 2026-12-28T10:01:45.696263Z
sprint: 994
sprint_id: db5390f0-6e40-5d4e-a0bb-8835971d019d
sprint_title: Agent workforce orchestration, supervision and collaboration gaps
---

Tracking only. See docs/research-agent-orchestration-2026-12.md recommendations 20 (T3 Code, Paseo). Depends on S994 stories 2,9.

Use the existing DAG, Foreman checkpoints and approval chain. Exercise a precheck, worker, question, deterministic gate and follow-up triggered by a PR. Restart between steps. Verify no duplicate side effect, no approval bypass, visible skipped runs and bounded retry. Document any existing coverage before extending the runner.

Before delivery, link existing evidence and scope only remaining gaps. For bus, principal or Bashy front-door changes include the agent-identity judge (source, build, test) on a claimed gate lane and record candidate pins and assertions.
