---
id: 43999b5f3049
kind: bug
title: 'Steward restarts after a stop: the seat is a driver''s seat'
seq: 4443
status: done
priority: p1
labels:
    - steward
    - dashboard
created: 2026-12-14T22:07:13.788905Z
assignee: codex-50458491
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
closed: 2026-12-14T23:35:56.957773Z
closed_by: claude-fable5.2
---

Order: first; ships on its own. Repos: bashy, yoke.

Symptom (owner, 2026-12-14): after the steward is stopped, the Start button in the Steward app (the window the tray's Steward item opens) cannot bring it back.

Cause as read from the code, NOT yet reproduced: confirm it against the Steward app before changing the seat rules, and record the confirmed root cause here. Every stop releases the seat (`stewardStandDown`, bashy `internal/agentos/steward_supervise.go`), and a start is refused unless the caller proves it holds the seat (`acquireStewardSeat`, `steward.go`). The app's Start stays disabled until an epoch is typed, reports a failed start only in the private chat, and claims the seat before the launch check, so a failed start spends an epoch. No test does start, stop, start.

Owner decision: the seat is a driver's seat. Stopping the engine does not vacate it; leaving is its own act (`steward release`).

Change:
- Stop keeps the seat. `stewardStandDown` no longer releases on a person's stop; it writes a kept-seat record (epoch, agent, time) beside `session.json`. `steward stop --release` and `steward release` vacate. Failed-start release paths unchanged.
- Start reuses the kept seat: a third case in `acquireStewardSeat` when the journal's seat is not vacant and its epoch equals the kept record's, whatever the episode or heartbeat state. Verified against the journal, never trusted from the file alone. A claim or takeover by someone else falls back to the attended path. A service restart then works too.
- App Start is one click: `stewardAppStart` (`steward_window.go`) skips authorize/claim when the kept seat is valid; `steward window status` reports `seat_kept`; the panel (yoke `pkg/meet/web/src/components/steward-panel.tsx`) shows the epoch field only when the seat is vacant or held by another.
- Launch check before any claim in the app path.
- Start writes a start outcome (same shape as `stop-outcome.json`); `GET /api/steward` (yoke `pkg/meet/steward_control.go`) returns it; the panel shows the failure text and its fix command.
- Clear `stopped-by-user` on the `--foreground` path and a stale `control.json` at start.
- kb page `run-the-host-steward-start-stop-restart-and-switch-its-backing-a`: restart is "stop, then start"; the claim recipe keeps `--grant` and `eval ... --export`.

Accepted risk (owner approved the plan): with a kept seat, `bashy steward start` succeeds unattended, including for an agent. No new epoch is minted.

Acceptance: tests for start, stop, start on the CLI and window paths; a kept seat lost to a takeover falls back to the attended path; the outcome field in `pkg/meet/steward_control_test.go`. `go test -short ./internal/agentos/ -run Steward` (bashy) and `go test ./pkg/meet/ -run Steward` (yoke) pass.

Confirmed product defect on 398035fa6f8f. TestStewardRestartAfterStop/window and /cli both red after real app claim and supervisor stand-down with a stub launch. Journal vacant=true epoch=1. stewardStandDown released the seat, stewardAppStartCheck demanded epoch 1 and acquireStewardSeat required authorize/claim. The panel disables Start without confirmation. Window claims precede CLI launch preflight and asynchronous failures only reach chat. Baseline Steward suite green (7.078s).

Additional reproductions. Changing the launcher episode and name after stop made both TestStewardRestartAfterStop heartbeats fail despite epoch 1 remaining nonvacant. Heartbeat and release still use the new launcher identity rather than the journal holder. TestCLIReleaseKeptSeat failed without an exported epoch because release only checked the flag and environment. Scope the fallback to the matching nonvacant kept epoch and retain the final journal fence.
