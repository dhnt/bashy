---
id: 1a10556686f0
kind: feature
title: Low disk or memory is told to the working agents, not only repaired by the steward
seq: 4451
status: todo
priority: p2
created: 2026-12-14T23:13:20.795349Z
---

Owner 2026-12-14: resource stats mainly help the agents; warn an agent when disk is too low. Today the steward's resource-alarm duty (bashy internal/agentos/steward_resource_alarm.go) samples and requests a repair through bashy fix; it does not tell the sessions that are filling the disk. Change: when the alarm trips, one message on the board to the live sessions on that host naming what is low, the figure and the command that frees space (for example the Go build cache), and again when it clears. No repeat while the state is unchanged. Acceptance: a test with a fake sampler and two fake sessions: one message each on trip, none while unchanged, one on clear.
