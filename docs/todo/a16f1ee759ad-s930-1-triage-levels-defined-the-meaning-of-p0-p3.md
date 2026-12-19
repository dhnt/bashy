---
id: a16f1ee759ad
kind: feature
title: 'S930.1 triage levels defined: the meaning of p0-p3 in the brief and help, and triage uses the existing point scale'
seq: 4854
status: done
priority: p1
labels:
    - fabric
created: 2026-12-18T23:34:17.751133Z
assignee: claude-fable5.2
sprint: 930
sprint_id: a3fea4da-8376-5795-bb23-4c3ebf3fe4fd
sprint_title: 'Bounded auto evolve, second cut: defined triage levels, no story joins a supervised running sprint'
closed: 2026-12-19T01:44:20.301063Z
closed_by: claude-fable5.2
submitted_by: claude-fable5.2
submitted: 2026-12-19T01:28:52.165131Z
---

Split from F2.5b (0c01d32b) at the Sprint 930 supervisor review, 2026-12-18: the one part with a measured need. Re-inspected the same day at yoke 75954d05 and bashy 699f7a9a; the first draft of this story was wrong about points and is corrected here.
Inspected:
- bashy/internal/agentos/triage_duty.go: briefTriage tells the triage seat "fix (include priority p0-p3 and positive integer points)" with no meaning for either; triageResult.valid accepts any positive integer.
- A point already has a meaning in code: yoke/pkg/ladder/story.go CapFor gives the effort estimate per point on the scale 1, 2, 3, 5, 8 (5, 8, 12, 20 and 30 minutes), and weave makes four times that the run's ceiling (yoke/pkg/weave/weave_impl.go weavePointRuntimeCap). A launch refuses any other value: "invalid points N (want 1,2,3,5,8); correct it before launch". The spree check budgets points times 50 production lines (yoke/pkg/weave/weave_size.go).
- The priority levels have no written meaning: the flag help reads "priority tier (p0|p1|p2|p3)" (yoke/pkg/todo/cli.go). Searched yoke/pkg, bashy/internal, bashy/kb, bashy/skills, docs/kb/pages and docs/workflow-chain-of-command.md; none found.
- Two gates read what the triage seat writes: canFix starts a fix unattended only at the priority floor (default p1), and the spree check sizes the change from the points.
Problems: (1) the triage seat is given no meaning for the level that decides whether a fix starts with no person; (2) triage accepts points the launcher then refuses (4, 6, 13), so a triaged fix can fail at launch; (3) the seat is not told the scale that exists.
Change (just enough): (1) one shared text for the levels, used by the triage brief and the --priority flag help: p0 interrupt current work; p1 next, in this or the next sprint; p2 scheduled backlog; p3 parked until it recurs. (2) triageResult.valid requires ladder.ValidPoints, and the error names the scale. (3) the triage brief states the scale from the ladder, read from CapFor and not retyped: 1, 2, 3, 5, 8 with their effort estimates.
Acceptance: unit tests: the triage brief contains the four level meanings and the point scale with the ladder's estimates; a triage reply with points 4 is refused with the scale named and one with points 3 passes; 'todo add --help' shows the level meanings; the reply format is otherwise unchanged.
Tests: unit (bashy/internal/agentos, yoke/pkg/todo). Judge: tests. Size: 1 point.
Not in this item (stays on F2.5b): a severity word, grading by a rule file, removing the automatic p0 on runtime reports.
Design: docs/sprint-930-master-execution-plan.md
