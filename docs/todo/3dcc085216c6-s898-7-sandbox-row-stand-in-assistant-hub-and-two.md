---
id: 3dcc085216c6
kind: story
title: 'S898.7 Sandbox row: stand-in assistant, hub and two outposts with no satellite; seat, message, reply, approval; non-owner and unconfirmed hub change refused'
seq: 4586
status: done
priority: p1
labels:
    - gateway
reporter: claude-fable5.2
created: 2026-12-15T22:23:53.28583Z
assignee: agy-gemini4-carbon
sprint: 965
sprint_id: 7c1b26a0-ca02-54bb-b3d0-428d961badbe
sprint_title: 'Both demos work on current code: Riverside Bikes and the on-call elf (Santa Mode)'
points: 3
closed: 2026-12-24T07:14:46.398173Z
closed_by: agy-gemini4-carbon
prepared_by: codex-gpt6-astra
prepared: 2026-12-16T17:49:28.560728Z
prepared_digest: sha256:674a40eb61df53f48ee8ef07eb331db72c00b8eaa768598008879330b9a9a187
submitted_by: agy-gemini4-carbon
submitted: 2026-12-24T03:41:19.363127Z
---

MVP scope (2026-12-23, moved from Sprint 910; this part is what to do):

One automated test of the ordinary approval path both demos rely on: an assistant asks, the request reaches the owner, the owner's answer through the assistant settles it, and the work continues. One stand-in assistant, a hostile stand-in hub, two outposts, no satellite. Refused with no effect: a non-owner, a forged or unconfirmed answer, a changed plan, the wrong outpost, a replay. Approvals reserved to the person (deploy, money, access) are NOT part of this and stay refused as today. The 'execution clearance' and freeze notes in the original text no longer apply.

## Original text

See docs/plan-dogfood-release-assistant-from-phone.md stage 2 S7 (G8). Preparation only per MB20475; upstream Yoke frozen at 5a3bbe0c01a3cac3e8d5cc60f04a8ef281b0126a. No dispatch clearance implied by ready.

Triage: P0 missing composite automated workflow coverage, independent of person-only enrollment policy. One worker, bounded about 30 minutes after execution clearance; stop and report a missing product prerequisite rather than widening scope. Existing feature overlap: reuse gateway_directive_test.go (gatewayGatedRun, gatewayApproveEvent, digest/host refusal), gateway_room_test.go, gateway_sync_test.go, gateway_drain_test.go, ask/gateway_test.go and webconsole/panel_needs_test.go. Do not reimplement S898 seat/attribution/approval features or S913 identity/S903 acceptance work.

Spec/assertions first: name the composite cases before implementation, referencing HITL and agent-identity contracts without changing their authority. One stand-in assistant, hostile stand-in hub, two separately identified outposts with independent temporary stores and no satellite. Assert per outpost: distinct sprint status; owner seat take; steward message and reply with caller attribution; ordinary approval settles only via existing confirmed gateway plan/digest path; non-owner mutation refused before effects; forged/unconfirmed, changed-digest, wrong-outpost and replay mutation refused with zero outpost effects. Person-only approval remains fail-closed; no enrollment or authority-policy change. If any existing contracted behavior must change, stop for the owning sprint, contract/assertions first.

Prior art: Go standard-library net/http/httptest (https://pkg.go.dev/net/http/httptest, BSD-3-Clause) already used here supplies isolated HTTP test servers/recorders. Reuse existing helpers; no copied external code, dependency, new harness or container. Security pitfalls: confused caller attribution, shared state between outposts, replay, digest/host mismatch, treating relay assertions as consent. Use synthetic callers and fixtures only; no live approval, credential, real host/hub or paid fallback.

Verification after execution clearance: verify an actually free exclusive gate-host claim before dispatch; S913 lane1 is occupied, and a lapsed lane2 lease is not proof of free capacity. No developer builds/tests/containers. Story owns automated composite test and relevant gateway/ask regressions, tied to exact candidate; manager owns one frozen full sprint gate. Do not substitute mock execution for boundary authorization checks. No tests have run for this preparation.

Integration: isolated paths, no shared-checkout source edits; exclude pkg/bus, pkg/principal and S913/S903 product scope. Coordinate managers before landing; retain prior S903-before-integration sequencing, refresh heads only after freeze release. Watch claim within 5m and replace if unclaimed; one short different-vendor review on submit (~10m), then manager acceptance and push/pin same pass after authorization, close when all scoped stories pass. Preparation-only clearance defers dispatch, tests, review, acceptance, merge and close; record that reason rather than claiming completion.

Prerequisites: MB20475 clears independent preparation only. Same-user enrollment decision plus 5866b8bac32f/652e4cadc516, 0a89845a96c7 and b8e5ddbe8579 still block person-only one-tap acceptance, not this ordinary-approval test preparation. No policy decision made here.
