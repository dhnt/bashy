---
id: 3f00796ec724
kind: feature
title: 'S879.3: stop rules gate which triaged items supervise starts'
seq: 4470
status: todo
priority: p1
labels:
    - fleet
reporter: owner
created: 2026-12-15T09:30:02.194314Z
sprint: 879
sprint_id: 1d3497e2-fd87-52be-a6c2-8a426299d554
sprint_title: 'Steward closes the feedback loop: triage duty and stop rules'
---

Spec: docs/plan-steward-triage-duty.md. Change 3. Priority floor p1, depth cap 2, root budget 3 sprints, three failed fixes go to Needs-you as one go/no-go. Limits are settings with those defaults. Includes the sandbox e2e of the Acceptance section.

Map onto what exists before adding anything (bashy feedback request, yoke pkg/issue intake and triage, bashy/internal/agentos steward_duties.go and supervise_duty.go, yoke pkg/agentpool, pkg/ask SupervisionPolicy). Smallest change that closes the story; a test that fails without it. Out of scope: everything under 'Not in this plan', pin bumps, any release.
