---
id: cb39698b34b4
kind: feature
title: S862.1 measured durations and resource holds, queryable
seq: 4320
status: todo
priority: p1
created: 2026-12-13T18:12:33.619952Z
sprint: 862
sprint_id: 916e2371-8dcd-5f78-8321-1f15f71957df
sprint_title: 'Measured scheduling: otel-timed stories and shared resources, a schedule from the dependency graph, and a sprint-manager eval'
---

Problem: bashy reports ETAs and plans work from guesses. Sprint 849: independent stories ran one after another for hours, a single gate host was the real bottleneck, and collisions on it were never measured. Known numbers were collected by hand (gate 241-299 s, the release build 6-8 min, worker runs 3-48 min with a long tail). Owner rule (2026-12-13): every ETA comes from measured durations, never a model's guess.

What exists: weave run spans carry agent, band, tool:model, issue, outcome and gate result; 'bashy otel query history' gives a median per command; 'bashy resources queue' knows holders and wait tickets; claims know who holds a host.

What bashy needs to do:
1. Complete the keys on the spans that exist, and add the missing spans: story lifecycle (claimed to accepted), gate run, release stage. Keys: kind, repo, size (points), agent and band, venue (host by role), outcome.
2. Record holds: when a capacity-limited resource (a gate host, a QA host, a registered resource) is held, record holder, wait time and hold time from the existing queue and claim events.
3. One query: 'bashy otel query durations --by KEYS [--json]' returns runs, p50 and p90 per key; 'bashy otel query holds' returns utilization and wait time per resource. With no history for a key it says so and gives the closest measured key (the ETA rule).
4. Bounded and agent-readable like the other otel verbs; no prompt, path or secret in any attribute.

Consumers: S862.2 (schedule), todo 1d43ddcd (mid-run check against history), Sprint 865 S4 (evidence).

Tests: spans carry the keys; a hold records wait and hold time; p50/p90 computed from a fixture store; a key with no history names the closest one; attributes pass the existing redaction test.
