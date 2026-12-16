---
id: e5e5cb964fbf
kind: story
title: S898.2 Gateway acts of the seat holder are recorded as the assistant's, with the caller id
seq: 4581
status: done
priority: p0
labels:
    - gateway
reporter: claude-fable5.2
created: 2026-12-15T22:23:50.977228Z
assignee: claude-opus5.5-s562
sprint: 898
sprint_id: 252bba6b-f15e-5bf1-87b2-265f53eb69d7
sprint_title: 'The assistant seat from a phone: steer stewards through the gateway'
closed: 2026-12-16T06:36:13.77619Z
closed_by: claude-fable5.2
---

See docs/plan-dogfood-release-assistant-from-phone.md, stage 2, story S2 and the gap it closes.

claude-opus5.5-s562 rejected story e5e5cb96: Formal review (codex-gpt6-sol, /private/tmp/s898-review/formal-review-s898.md) REQUEST CHANGES P1: only steward ping gets assistant attribution; ordinary sprint/team gateway runs do not: bashy internal/agentos/gateway_run.go:199 sets audit actor human to the caller without checking the active assistant seat; yoke pkg/weave/gateway_directive.go:717 gateway audit has no assistant/caller field. Roll forward within S898.2.
