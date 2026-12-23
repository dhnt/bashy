---
id: 386c85e2ef11
kind: feature
title: S945.1 Extensible sentence-exam harness and pilot corpora
seq: 4926
status: done
priority: p2
labels:
    - dhnt-lang
created: 2026-12-20T10:47:51.556313Z
assignee: codex-gpt6-astra
sprint: 945
sprint_id: dab7edc8-4768-532d-ade9-1352dd03e701
sprint_title: Engineering an evolving language for agent societies
depends:
    - 851646fcb29c
    - 51c2b33a4cf0
closed: 2026-12-22T13:10:19.861758Z
closed_by: codex-gpt6-astra
submitted_by: codex-gpt6-astra
submitted: 2026-12-22T13:08:00.458593Z
---

Plan: docs/sprint-945-master-execution-plan.md (S945.1). Reuse the read-only delegate, sandbox broker, book modes and random end-state check. Support --translate AGENT and --relay SENDER RECEIVER --arm nl|cnl|bashsharp. Pin the reference and model manifest. An outside model authors 24 requests (6 ambiguous or owner-only, 3 unsupported) and 16 relays (2 unsupported, 2 injection probes) before runs. Scrub fixtures. Accept when offline fake-agent Go tests and a dry report demonstrate new cases by data alone, correct decisions and effects, faults distinct from failures, complete token accounting, Wilson bounds and exact paired McNemar. Require the S945.7 methods review before freezing the harness. Record a dated protocol revision before any live measurement. Demonstrate a scrubbed offline replay from fixtures through report for S945.9.
