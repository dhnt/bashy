---
id: aa4932d4524a
kind: feature
title: 'S879.1: a filed finding records its parent item and depth'
seq: 4468
status: done
priority: p1
labels:
    - fleet
reporter: owner
created: 2026-12-15T09:30:01.352093Z
assignee: pool-7k2hpbkewo4sppdy
sprint: 879
sprint_id: 1d3497e2-fd87-52be-a6c2-8a426299d554
sprint_title: 'Steward closes the feedback loop: triage duty and stop rules'
closed: 2026-12-15T14:07:14.005126Z
closed_by: claude-fable5.2
---

Spec: docs/plan-steward-triage-duty.md. Change 1. An agent names the item it was working on when it files; the filed item stores parent and depth (0 from a person, parent depth + 1 otherwise). Decide the flag from what feedback request already has (--ref may already carry it) and say so in help.

Map onto what exists before adding anything (bashy feedback request, yoke pkg/issue intake and triage, bashy/internal/agentos steward_duties.go and supervise_duty.go, yoke pkg/agentpool, pkg/ask SupervisionPolicy). Smallest change that closes the story; a test that fails without it. Out of scope: everything under 'Not in this plan', pin bumps, any release.
