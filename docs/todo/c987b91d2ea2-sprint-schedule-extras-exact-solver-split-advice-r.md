---
id: c987b91d2ea2
kind: feature
title: 'sprint schedule extras: exact solver, split advice, replan on an event'
seq: 4384
status: todo
priority: p2
created: 2026-12-14T13:50:54.509119Z
---

Cut from S862.2's MVP (owner go 2026-12-14 on the triage). Pick up only when the MVP schedule is in use and a measured gap shows: an exact solver for small graphs, flagging stories worth splitting (on the critical path, split overhead less than the saving), and replanning when a run fails or a defect arrives. Depends on b9ca60bb.

Added 2026-12-14 (Sprint 862 trim): gate run and release stage spans. They run on remote hosts and their spans do not reach the dev box store yet; they need a route for remote spans first.
