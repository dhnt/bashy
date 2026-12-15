---
id: 70a867784cce
kind: feature
title: 'S879.2: steward duty triage leases one triage seat per pass and gives each queued item one outcome'
seq: 4469
status: done
priority: p1
labels:
    - fleet
reporter: owner
created: 2026-12-15T09:30:01.784203Z
assignee: pool-7k2hpbkewo4sppdy
sprint: 879
sprint_id: 1d3497e2-fd87-52be-a6c2-8a426299d554
sprint_title: 'Steward closes the feedback loop: triage duty and stop rules'
closed: 2026-12-15T14:07:17.808827Z
closed_by: claude-fable5.2
---

Spec: docs/plan-steward-triage-duty.md. Change 2. Outcomes: fix, park, known, reject. Lower band than a manager; a different vendor from the reporter where a binding allows. Empty queue leases nothing; shaping auto off runs nothing; the seat is released when the pass ends.

Map onto what exists before adding anything (bashy feedback request, yoke pkg/issue intake and triage, bashy/internal/agentos steward_duties.go and supervise_duty.go, yoke pkg/agentpool, pkg/ask SupervisionPolicy). Smallest change that closes the story; a test that fails without it. Out of scope: everything under 'Not in this plan', pin bumps, any release.
