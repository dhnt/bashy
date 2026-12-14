---
id: 239197abc4ed
kind: task
title: 'S851.2 intake beyond panics: outpost rollback/quarantine and weave needs-steward self-heal events, plus an OTel sweep of failed and anomaly spans, file through feedback.Capture'
seq: 4213
status: done
priority: p1
labels:
    - feedback
created: 2026-12-13T03:21:36.420736Z
assignee: claude-opus5.5-s851
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: bashy fixes itself from runtime evidence (L9 + L6)'
closed: 2026-12-14T07:35:20.756452Z
closed_by: claude-opus5.5-s851
---

Problem: self-healing acts but leaves no defect: outpost internal/agent/upgrade (pending_confirm auto-revert, quarantine) and internal/agent/selfcheck report only to the heartbeat; yoke/pkg/weave/weave_reaper.go needs-steward flags and bashy steward_maintenance.go healthFindings never create issues. A heal that keeps recurring is a defect nobody sees.
Change: each event class calls feedback.Capture (class self-heal, stable signature = component + event + cause class) so it drains/files like any defect; outpost uses the existing feedback drain, no new service.
Acceptance: per event class, a fixture event files once; a recurrence raises priority (issue.File L1 path); a heal that succeeds once and never recurs stays p3. Scope crosses outpost + yoke + bashy: follow CLAUDE.md drift rules (bashy mod drift clean).

Scope (2026-12-13, MVP re-plan, plan docs/sprint-851-master-execution-plan.md): narrowed to two self-heal sources, outpost upgrade rollback/quarantine and weave needs-steward, plus one OTel sweep: failed exec spans and spans flagged run.anomaly (set in yoke/pkg/telemetry/invocation.go and read by nothing today) are filed through feedback.Capture, signature = command/verb + exit class, deduped by issue.File. Steward health findings stay with F2.3 (62ae70f0). The OTel sweep depends on traces being kept: a67c0b93 (collector down since about 2026-11-22) is root-caused first. Acceptance adds: a fixture failed span and a fixture anomaly span each file once; a repeat raises the count, not a new item.
