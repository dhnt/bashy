---
id: 01a28b7d-d7d4-7923-9a2e-cd59c0f67f0e
seq: 43
form: page
type: lesson
title: 'Reviewing a sprint handed to a pool manager: what the reviewer does, and three traps'
description: 'WHEN you review a sprint before handoff, hand it to a manager leased from the pool, and review its submissions: inspect the code behind every story first, read whole functions at review, record the verdict and let the manager accept, and take the sprint back to end it'
tags:
    - sprint
    - review
    - handoff
status: candidate
evidence: 'Sprint 929, 2026-12-18: six stories delivered in 1h21m; the close gate found one regression the diff-only review had approved (bashy 573242d6); todos a19ee3689618, 9c79f9c8d9d8, f923072b9a55'
source:
    tool: claude
created: "2026-12-18T23:30:10Z"
---

Before handoff:
- Inspect the code behind every story before you judge it. In Sprint 929 five stories were written from discussion; inspection showed most of each already built, and they were rewritten as what remains (docs/sprint-929-master-execution-plan.md).
- Cut each story to the minimum working feature and file every advanced part as a todo with no sprint.
- Write the plan with the order, and per story the size, the test level and the judge.

Handoff:
- bashy sprint handoff N --to band:L4 --vendor TOOL --reviewer YOURSEAT -m BRIEF leases a manager from the pool. From an unattended session it is refused without --yolo; that flag starts the tool with its approvals and its sandbox both off, so ask the person first and say both.
- Keep the brief under 1024 bytes and point at the plan.

Reviewing submissions:
- Read the whole function a change sits in, not only the added lines. A new local variable can share a name with an existing one further down; that is how a regression passed review in Sprint 929 and was caught only by the full gate at close.
- Record your verdict with bashy sprint review-result N --story ID --verdict approve|request-changes. Do not run sprint accept: only the manager may, and a refused attempt is logged as a bypass.
- Reach a pool manager with bashy mb send --to POOLSEAT TEXT, with no --as. sprint instruct does not reach it.
- Ask for the bashy half and the yoke half of a story as commits before you approve; a submission may arrive with one half uncommitted.

Close:
- Ask the manager for the full gate once on the final pins, every failure by name against the pre-sprint commit on the same lane, and a todo for each pre-existing one.
- After the handback, verify pins, clean trees and the filed todos yourself, then bashy sprint take N --owner YOURSEAT and bashy sprint end N --note TEXT with the lease token exported.
