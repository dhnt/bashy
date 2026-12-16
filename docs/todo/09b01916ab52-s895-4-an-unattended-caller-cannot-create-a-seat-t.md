---
id: 09b01916ab52
kind: bug
title: 'S895.4: an unattended caller cannot create a seat that needs a person: the dispatch carries unattended approvals or is refused with the flag to add'
seq: 4549
status: done
priority: p0
labels:
    - chain
    - supervise
reporter: owner
created: 2026-12-15T19:37:27.665706Z
assignee: pool-zmkcj3kwdpuzm3tn
sprint: 895
sprint_id: 328bb79b-66e5-55e5-978a-a529fedbaa7e
sprint_title: 'Every level watches the work it assigned: nudge, step in, reassign'
points: 3
closed: 2026-12-16T02:08:39.03716Z
closed_by: claude-fable5.2
---

Spec: docs/plan-accountability-chain.md (umbrella), story S4. Folds in todo 84a8683b gap 1.

Root cause (2026-12-15): the steward dispatched a Sprint 886 manager via `bashy sprint handoff --to band:L4` with no --yolo; agentpool launched the seat with Yolo=false (settings default off), and the seat sat at its first approval prompt for 41 minutes.

Change (yoke only, just enough):
- In yoke/pkg/agentpool, a lease made by an UNATTENDED caller must launch with unattended approvals, or be refused. Unattended = BASHY_UNATTENDED_AGENT truthy, or WEAVE_ISSUE+WEAVE_AGENT set (mirror bashy/internal/agentos/genie.go unattendedAgentContext), or stdin is not a terminal. Effective yolo is the explicit flag (WithYoloFlag) else settings.Yolo.
- If effective yolo is false and the caller is unattended: return an error (no seat started, nothing leased) that names the cause and the fix as a runnable command: rerun with `--yolo`, or set "yolo": true in the pool settings.json (name the path). An explicit `--yolo=false` from an unattended caller is also refused (it would create a seat that needs a person).
- Apply at the single choke point (Pool.Lease) so sprint handoff (yoke/pkg/weave/sprint_pool.go leaseSprintSeat), the steward supervise duty, triage and fleet pool reconcile are all covered. Keep the attended interactive path unchanged.
- Also add `LeasedAt time.Time json:"leased_at,omitempty"` on Session, set when a lease is granted (used later by the S1 progress record). Nothing else.
- Update the pool help text (command.go) to say an unattended caller is refused without --yolo.

Tests: unit tests in yoke/pkg/agentpool with a fake backend: unattended+no yolo → refused, error names --yolo, no session started; unattended+yolo → leased with Yolo true and LeasedAt set; attended+no yolo → unchanged behaviour.
Verify: `cd yoke && go test ./pkg/agentpool/ ./pkg/weave/ -run 'Pool|Lease|Sprint' -count=1` plus `go vet ./pkg/agentpool/`.

House rules: no containers, no push, no pin bumps. Do not touch yoke/pkg/fleet/cloudboxfake or yoke/pkg/social (Sprint 886). Explicit pathspecs on commit.
