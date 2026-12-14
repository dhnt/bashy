---
id: c2bcb3989fd1
kind: feature
title: 'Dashboard data: steward, quota and sessions panels on steward dashboard --json'
seq: 4444
status: todo
priority: p2
labels:
    - steward
    - dashboard
created: 2026-12-14T22:07:14.339506Z
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
---

Order: second. Repos: yoke (`pkg/board`), bashy (`internal/agentos`).

The page reads only what a command returns. Add panels to the existing `bashy steward dashboard --json` (`bashy-board-v1`) so `--expand` and `/api/sprint/panel/{id}` work unchanged:
- `steward`: seat (holder, epoch, kept), session (`bashy-steward-session-v1`), `shape auto` state, last run of each duty. New reader `bashy steward duties [--json]` over `duty-runs.jsonl` (nothing reads it today).
- `quota`: rows of `bashy model quota --json` (yoke `pkg/llmbudget/quota.go`).
- `sessions`: one vendor-neutral list keyed by the room card id (yoke `pkg/room`), covering agent seats, weave task cards and pool instances. Fields from `bashy chat sessions --json` joined with the `agents` assignment: id, tool, model, band, mode, task, reach, sprint, state, last_progress, attachable.
- Attach and steer stay the existing verbs by session id (`bashy chat attach|steer|interrupt ID`, `bashy weave pause|resume|kill`). `chat steer` and `chat interrupt` gain `--json`.

Acceptance: `go test ./pkg/board/...`; `bashy steward dashboard --json --expand steward,quota,sessions` and `bashy steward duties --json` return the fields above.
