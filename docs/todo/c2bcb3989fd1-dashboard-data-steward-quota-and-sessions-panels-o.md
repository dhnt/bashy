---
id: c2bcb3989fd1
kind: feature
title: 'Dashboard data: steward, quota and sessions panels on steward dashboard --json'
seq: 4444
status: done
priority: p2
labels:
    - steward
    - dashboard
created: 2026-12-14T22:07:14.339506Z
assignee: codex-50458491
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
closed: 2026-12-14T23:36:04.408468Z
closed_by: claude-fable5.2
---

Order: second. Repos: yoke (`pkg/board`), bashy (`internal/agentos`).

The page reads only what a command returns. Add panels to the existing `bashy steward dashboard --json` (`bashy-board-v1`) so `--expand` and `/api/sprint/panel/{id}` work unchanged:
- `steward`: seat (holder, epoch, kept), session (`bashy-steward-session-v1`), `shape auto` state, last run of each duty. New reader `bashy steward duties [--json]` over `duty-runs.jsonl` (nothing reads it today).
- `quota`: rows of `bashy model quota --json` (yoke `pkg/llmbudget/quota.go`).
- `sessions`: one vendor-neutral list keyed by the room card id (yoke `pkg/room`), covering agent seats, weave task cards and pool instances. Fields from `bashy chat sessions --json` joined with the `agents` assignment: id, tool, model, band, mode, task, reach, sprint, state, last_progress, attachable.
- Attach and steer stay the existing verbs by session id (`bashy chat attach|steer|interrupt ID`, `bashy weave pause|resume|kill`). `chat steer` and `chat interrupt` gain `--json`.

Acceptance: `go test ./pkg/board/...`; `bashy steward dashboard --json --expand steward,quota,sessions` and `bashy steward duties --json` return the fields above.

Added by the supervisor 2026-12-14 (owner: the page must show the way work runs now: the owner talks to one main agent through the steward chat, that agent hands sprints to manager sessions and reviews them):
- `sessions` rows also carry `role` (supervisor, manager, reviewer, worker) and `sprint`, read from the sprint card's lease and reviewer fields and the story claims; nothing new is stored.
- New panel `work`: one row per sprint or todo in flight: id, title, supervisor, manager, reviewer, stage (planned, handed off, working, submitted, accepted), time in that stage, and waiting_on (owner, reviewer, manager, nobody). Read from the sprint thread events that `bashy sprint wait` already matches.
Acceptance adds: `--expand work` returns a handed-off sprint with its manager and reviewer, and a submitted story shows waiting_on reviewer.

STOP per three-failure rule at c2bcb3989fd1. Manager and both workers independently ran go test ./pkg/board/... concurrently on the same in-progress workspace. All three failed TestTerminalAndJSONGoldens (new default panels include live host data even for injected fixture sources, changing both hashes) and TestTodoSourceUsesRegisteredSprintStoresInsteadOfCheckoutSnapshots/registered-store-unreadable=false (fixture discovers three unreadable personal stores outside its stub). Manager exit 1 in 25.406s. Do not rebaseline live output. Isolate dashboard inputs via board sources and isolate the todo fixture before retrying. TestWorkPanelHandoffAndSubmission passed and targeted chat tests passed in 3.929s. CLI build and expanded data validation pending. Unpublished edits in yoke weave #5 and CLI weave #6. No endpoint, page or dock work started. First two stories submitted, pins d2016f6b51. No hosted deploy or gate use.

Confirmed on untouched upstream yoke c577cbfb before fixture changes. Both TestTerminalAndJSONGoldens and TestTodoSourceUsesRegisteredSprintStoresInsteadOfCheckoutSnapshots already fail. The latter discovers three real non-default personal stores via todo.Root despite stubbing todoExec. Golden baseline 112e477b predates 960604e8 excluding blocked items from PendingItems (2 pending instead of 3) and added repo metadata in utilization. Current upstream hashes cacdedae and 79cbd531. Keep that utilization behavior, check reviewed deterministic fixture output with injected host data, and give the store fixture a private root.
