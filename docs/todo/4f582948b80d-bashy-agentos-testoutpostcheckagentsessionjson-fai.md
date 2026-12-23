---
id: 4f582948b80d
kind: test
title: 'bashy agentos: TestOutpostCheckAgentSessionJSON fails (pre-existing, seen during Sprint 926 S4)'
seq: 4803
status: todo
priority: p3
created: 2026-12-18T18:35:33.13257Z
---

Triage 2026-12-23: the full run on the gate host on 2026-12-23 had one failure and it was another test. Confirm this one ran and was not skipped, then close.

## Original text

Seen failing in bashy internal/agentos during Sprint 926 S4 (worker run #25); not caused by 926. Root cause not yet investigated: run the test alone (unit, time-boxed in minutes), identify the failure by name against the last green evidence, then fix where the cause lives.
