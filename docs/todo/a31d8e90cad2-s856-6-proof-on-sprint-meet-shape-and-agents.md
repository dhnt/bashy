---
id: a31d8e90cad2
kind: test
title: S856-6 Proof on sprint, meet, shape and agents
seq: 4250
status: done
priority: p1
created: 2026-12-13T09:32:51.899349Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-13T20:15:04.878783Z
closed_by: claude-fable5.2-s856
---

Owner 2026-12-13: the first faces are sprint, meet and shape, in addition to today; they replace weave list and todo list as the proof set. agents stays, because its face is the fleet view and screenshot Sprint 857 needs. weave list and todo list remain generator test fixtures (S856-2).

Sandbox end-to-end with a stand-in person: each of the four tools shows a correct face on terminal and web (and in a desktop assistant if S856-1 passed) from one JSON result with no per-tool view code, and its pushed page reaches a fake hub (S856-7). No browser tests on the dev box. Depends on S856-3, S856-7, S856-8. Spec: docs/plan-faces-and-promotion-2026-12.md.
