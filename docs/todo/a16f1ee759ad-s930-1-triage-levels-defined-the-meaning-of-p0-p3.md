---
id: a16f1ee759ad
kind: feature
title: 'S930.1 triage levels defined: the meaning of p0-p3 and of a point, in the triage brief and the flag help'
seq: 4854
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-18T23:34:17.751133Z
sprint: 930
sprint_id: a3fea4da-8376-5795-bb23-4c3ebf3fe4fd
sprint_title: 'Bounded auto evolve, second cut: defined triage levels, no story joins a supervised running sprint'
---

Split from F2.5b (0c01d32b) at the Sprint 930 supervisor review, 2026-12-18: the one part with a measured need.
Inspected: bashy/internal/agentos/triage_duty.go briefTriage tells the triage seat "fix (include priority p0-p3 and positive integer points)" and says nothing about what a level or a point means; yoke/pkg/todo/cli.go help reads "priority tier (p0|p1|p2|p3)". Two gates now read those values: canFix starts a fix unattended only at the priority floor (default p1), and the spree check budgets a change at points times 50 lines (yoke/pkg/weave/weave_size.go). No definition was found in the triage brief, the todo help or yoke/pkg/issue.
Problem: the values that decide what starts with no person, and how big it may be, are written by a seat that is given no meaning for them.
Change (just enough): one shared text in yoke, used by the triage brief and by the --priority and --points flag help: p0 interrupt current work; p1 next, in this or the next sprint; p2 scheduled backlog; p3 parked until it recurs; one point is about half an hour of agent work and about 50 production lines.
Acceptance: unit tests: the triage brief contains each of the four level meanings and the meaning of a point; 'todo add --help' shows them; the triage reply format and its validation are unchanged.
Tests: unit (bashy/internal/agentos, yoke/pkg/todo). Judge: tests. Size: 1 point.
Not in this item (stays on F2.5b): a severity word, grading by a rule file, removing the automatic p0 on runtime reports.
Design: docs/sprint-930-master-execution-plan.md
