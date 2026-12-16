---
id: 74c3aa3d3254
kind: feature
title: 'S895.1: steward watches the managers it dispatched: progress record, five-minute check after dispatch, ladder of nudge, step in, reassign, each rung journaled'
seq: 4546
status: assigned
priority: p0
labels:
    - chain
    - supervise
reporter: owner
created: 2026-12-15T19:37:26.344179Z
assignee: claude-opus5.5
sprint: 902
sprint_id: 8586785d-6077-51a8-b301-870fa0ab49c9
sprint_title: 'Work flows at the speed an outpost can verify: flow settings with shipped defaults'
points: 5
---

Spec: docs/plan-accountability-chain.md (umbrella), story S1. Folds in todo 84a8683b gap 2.

Goal: the steward watches every manager (and supervisor) seat it dispatched. A seat with no progress for a set time is found and walked through the ladder, each rung journaled.

Progress record (no new store): for each leased pool session (yoke agentpool Session: ID, PID, Lease, Request{Role,Sprint,Item}, Agent) compute last-progress = latest of: dispatch time (from the steward journal entry written at lease, or the pool status file mtime fallback), sprint card activity (conductor claimed / lease holder / thread or story updates via the board), and processor time of PID (growth since last check; keep the previous sample in the steward's existing state). Put the code in bashy/internal/agentos (new file e.g. supervise_progress.go). Use existing proc helpers (steward_proc_unix.go / _other.go) for CPU where possible.

Stalled = no progress for the threshold: fresh dispatch never claimed: default 10m; claimed with no output: default 30m. Settings: flag on `bashy steward supervise` where one exists, env BASHY_STALL_FRESH / BASHY_STALL_CLAIMED (Go durations), the existing ask rules settings file (ask.LoadRules Supervise limits) and the shipped default, in that precedence.

Ladder in superviseTick (bashy/internal/agentos/supervise_duty.go), in order, one rung per tick, each a steward journal entry (yoke/pkg/steward journal) with item, seat, rung, reason:
 1. nudge: d.steer(seat, "no progress for X: report status or claim the sprint") (bus/steer already in deps).
 2. step in: look at the seat: process gone, approval prompt waiting, quota/error in its log; record what was found; fix what the steward can (e.g. release a seat whose process is gone).
 3. reassign: release the lease (p.Release) and lease a fresh seat for the same Request (unattended, so with yolo), bounded by the existing stop rules (limits.Failures); at the limit report upward via the existing mail/Needs-you path instead.
A five-minute check after dispatch: the first look happens at the next supervise tick ≥5m after lease (the duty interval is already 5m). A healthy slow seat (CPU growing or card activity) is never disturbed.

Inject time, CPU sampler and journal through superviseDeps so tests are deterministic. Tests in bashy/internal/agentos: stalled fresh dispatch → nudge, then step in, then reassign over three ticks in order with journal entries; healthy slow seat (CPU grows) → untouched; thresholds from env override default; reassign stops at the failure limit and reports.
Verify: `cd bashy && go test ./internal/agentos/ -run 'Supervise|Steward' -count=1` and `go vet ./internal/agentos/`.

House rules: no containers, no push, no pin bumps; do not need a new yoke field (if pool Session lacks lease time, use the journal). Do NOT edit internal/agentos/{agentos,atlas,cobra_schema}.go (Sprint 886 owns them). Explicit pathspecs on commit.
