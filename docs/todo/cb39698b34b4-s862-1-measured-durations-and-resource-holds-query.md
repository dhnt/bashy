---
id: cb39698b34b4
kind: feature
title: S862.1 measured durations and resource holds, queryable
seq: 4320
status: done
priority: p1
created: 2026-12-13T18:12:33.619952Z
assignee: codex-s862
sprint: 862
sprint_id: 916e2371-8dcd-5f78-8321-1f15f71957df
sprint_title: 'Measured scheduling: otel-timed stories and shared resources, a schedule from the dependency graph, and a sprint-manager eval'
closed: 2026-12-14T14:31:00.745157Z
closed_by: codex-s862
---

Problem: bashy reports ETAs and plans work from guesses. Sprint 849: independent stories ran one after another for hours, a single gate host was the real bottleneck, and collisions on it were never measured. Known numbers were collected by hand (gate 241-299 s, the release build 6-8 min, worker runs 3-48 min with a long tail). Owner rule (2026-12-13): every ETA comes from measured durations, never a model's guess.

What exists: weave run spans carry agent, band, tool:model, issue, outcome and gate result; 'bashy otel query history' gives a median per command; 'bashy resources queue' knows holders and wait tickets; claims know who holds a host.

What bashy needs to do:
1. Story durations from the board: the sprint threads already record claim, takeover, submit and accept with timestamps; the query reads them, so history exists on the first day and no new story span is needed. Complete the keys on the existing weave run spans. Keys: kind, repo, size (points), agent and band, venue (host by role), outcome. Gate run and release stage spans are backlog (c987b91d): they run on remote hosts and their spans do not reach this host's store.
2. Record holds: when a capacity-limited resource (a gate host, a QA host, a registered resource) is held, record holder, wait time and hold time from the existing queue and claim events.
3. One query: 'bashy otel query durations --by KEYS [--json]' returns runs, p50 and p90 per key; 'bashy otel query holds' returns utilization and wait time per resource. With no history for a key it says so and gives the closest measured key (the ETA rule).
4. Bounded and agent-readable like the other otel verbs; no prompt, path or secret in any attribute.

Consumers: S862.2 (schedule), todo 1d43ddcd (mid-run check against history), Sprint 865 S4 (evidence).

Tests: story durations from a fixture board thread (claim, takeover, accept); weave run spans carry the keys; a hold records wait and hold time; p50/p90 computed from a fixture store; a key with no history names the closest one; attributes pass the existing redaction test.
