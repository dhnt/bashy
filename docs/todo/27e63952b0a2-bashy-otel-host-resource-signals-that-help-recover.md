---
id: 27e63952b0a2
kind: feature
title: 'bashy otel: host resource signals that help recover a failed session'
seq: 4383
status: todo
priority: p2
labels:
    - otel
created: 2026-12-14T13:46:39.679066Z
---

Owner (2026-12-14, while reviewing Sprint 865): a session that simply stops is an auto heal/repair opportunity on any OS, because the cause is often the host: a misbehaving tool using up disk, memory or CPU, or a system bug. bashy otel should be designed to help recover such cases.

Seen the same day on the dev box: a standalone build failed with 'no space left on device' at 1.1 GB free; the Go build cache had grown to 54 GB in a day. Nothing recorded which commands filled it.

Today bashy otel answers about exec spans (failed, cost, why-slow, bounds); it holds no host resource history. Sprint 865 S1 puts a point-in-time host snapshot (free disk, memory, load) and the window's failed spans into the fixer's evidence. This todo is the rest: resource use over time and per command in the telemetry store (bounded, agent-readable, like the other otel verbs), so a fixer can name the offender, and so recovery can start before a session ends. Rod, not fish: signals and a query verb; what to do about them is the fixer agent's and the chain of command's decision.

Nothing is built on this sighting alone beyond S1's snapshot; design it as its own sprint when picked up.
