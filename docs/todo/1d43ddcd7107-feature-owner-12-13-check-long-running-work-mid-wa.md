---
id: 1d43ddcd7107
kind: task
title: 'Feature (owner 12-13): check long-running work mid-way, driven by empirical durations. Every multi-lane run (release QA per OS, dist, tour legs, weave runs, CI workflows) records its per-lane durations; the next run compares live lanes against that history and against sibling lanes: when the others have finished (or a lane exceeds its usual duration by a margin), flag it at once and inspect its live state/log instead of waiting for the planned timeout. Needs: a progress/status probe for any long-running process or workflow (if a lane cannot be inspected mid-way, that is the gap to fix), and a duration ledger. Trigger example: rc.54 QA 12-13, Linux and macOS done in minutes, Windows had already failed but was waited on until the 10-min timeout.'
seq: 4264
status: todo
priority: p1
created: 2026-12-13T11:05:33.371083Z
---


Owner 12-13 (addendum): build it into dhnt/bashy on its built-in otel (bashy otel serve / the OTel store): every long-running task and each lane emits spans (start, progress events, end, verdict); the duration history is read from the otel store; a watcher compares live lanes with siblings and history and flags or cuts down a lane that has failed or stalled, instead of waiting out the planned timeout. Applies to any task bashy runs (dag targets, weave runs, release lanes, workflows it starts), not just releases.

Owner 12-13 (addendum 2): every ETA a bashy tool or app reports comes from this empirical duration data (the otel store: past runs of the same task, lane, host), never from an LLM guess. When there is no history, say so and give the measured duration of the closest task.
