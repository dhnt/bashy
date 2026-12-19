---
id: cb9d1b875169
kind: feature
title: S931.4 send a source proposal back for rework
seq: 4861
status: done
priority: p2
labels:
    - shaping
created: 2026-12-19T00:26:15.472221Z
assignee: pool-aqdyp5przarg45i3
sprint: 931
sprint_id: 94a5a0b7-bb59-508e-b1f1-2eff812e2728
sprint_title: 'Shaping lane, round one: source proposals under contract, undo after approval, upgrade past landed work, rework'
closed: 2026-12-19T03:26:48.456495Z
closed_by: pool-aqdyp5przarg45i3
submitted_by: pool-aqdyp5przarg45i3
submitted: 2026-12-19T03:26:45.044007Z
---

Reviewed 2026-12-18 (Sprint 931 supervisor review); inspected at yoke a51845c6 and bashy 6599f085; rewritten as what remains.
Behaviour wanted. A reviewer with a finding can send a source proposal back to the agent that made it, with a note, and get the same proposal updated: 'bashy shape wish src/REPO --rework ID NOTE'. The agent works on the proposal's own head in an isolated clone; its new commit is added to the proposal; the recorded test (repository gate, then the story's tests) runs again and replaces the old result; the proposal keeps its number, title and author. The live checkout is untouched until approval, as today.
Inspected: the verbs for a source proposal are wish, status, show, preview, diff, verify, approve and undo (executeShapeSource). wishShapeSource always clones the local branch and opens a NEW proposal. yoke/pkg/src/pr.go can open, get, list, close and merge a proposal; nothing updates an open one's head. The delegate takes a directory and a task (shape.DelegateRequest). On 2026-12-18 a one-line finding on proposal 3 could only be approved as it was and fixed afterwards.
Contract first: the shape contract (after S931.1) gains the rule and one assertion per case: rework updates the same proposal and reruns its test; a rework whose test fails is recorded as failed and cannot be approved; rework of a proposal that is not open is refused with the fix named; --rework on an app is refused.
Acceptance: unit tests for each case with the stub shaping agent, cited by the contract.
Tests: unit, then the contract's check on the gate host. Judge: none planned; tests and assertions carry it. Size: 3 points.
Not in this item: rework by a different agent than the author; a limit on rounds; rework of a shaped app's candidate.
Design: docs/sprint-931-master-execution-plan.md
