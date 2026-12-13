---
id: 239197abc4ed
kind: task
title: 'S851.2 self-heal events file issues (L9b): outpost rollback/quarantine/selfcheck failures, weave needs-steward and steward health findings go through issue.File'
seq: 4213
status: todo
priority: p1
labels:
    - feedback
created: 2026-12-13T03:21:36.420736Z
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: bashy fixes itself from runtime evidence (L9 + L6)'
---

Problem: self-healing acts but leaves no defect: outpost internal/agent/upgrade (pending_confirm auto-revert, quarantine) and internal/agent/selfcheck report only to the heartbeat; yoke/pkg/weave/weave_reaper.go needs-steward flags and bashy steward_maintenance.go healthFindings never create issues. A heal that keeps recurring is a defect nobody sees.
Change: each event class calls feedback.Capture (class self-heal, stable signature = component + event + cause class) so it drains/files like any defect; outpost uses the existing feedback drain, no new service.
Acceptance: per event class, a fixture event files once; a recurrence raises priority (issue.File L1 path); a heal that succeeds once and never recurs stays p3. Scope crosses outpost + yoke + bashy: follow CLAUDE.md drift rules (bashy mod drift clean).
