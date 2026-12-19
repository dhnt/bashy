---
id: 34f85694f251
kind: enhancement
title: S931.1 the shape contract asserts source proposals, citing Go tests
seq: 4863
status: done
priority: p1
labels:
    - shaping
created: 2026-12-19T00:26:16.092062Z
assignee: pool-aqdyp5przarg45i3
sprint: 931
sprint_id: 94a5a0b7-bb59-508e-b1f1-2eff812e2728
sprint_title: 'Shaping lane, round one: source proposals under contract, undo after approval, upgrade past landed work, rework'
closed: 2026-12-19T02:16:54.191024Z
closed_by: pool-aqdyp5przarg45i3
submitted_by: pool-aqdyp5przarg45i3
submitted: 2026-12-19T02:16:52.274527Z
---

Reviewed 2026-12-18 (Sprint 931 supervisor review); inspected at yoke a51845c6 and bashy 6599f085; rewritten as what remains.
Behaviour wanted. The shape contract states how a source proposal behaves and proves it, so later stories on this surface can change the contract first.
Inspected: bashy/shapeware/shape/CONTRACT.md has assertions S-01 to S-32 for shaped apps and one paragraph on source proposals marked not yet asserted (added 2026-12-18). Its launcher is a one-line shim, 'shape', written by the build step of shapeware/shape/dag.md; it cannot cite a Go test. The chain-of-command surface gets 'session gotest PKG NAME' by copying agent-identity's dag.md as its launcher (shapeware/chain-of-command/dag.md build). Source proposals are proven today only by TestGatewayShapeSourceProposal and TestShapeSourceWishTitleAuthorTestsAndBase in ./internal/agentos; both need a stub shaping agent, which a console assertion cannot supply.
Change (just enough): the shape surface's build also provides the launcher the other two surfaces use, so an assertion may read 'session gotest PKG NAME'; the not-yet-asserted paragraph becomes numbered assertions, one per case, each citing one exact test (split the two existing tests by case where a case has no test of its own): a wish builds in isolation and leaves the live checkout untouched; the wish names its base; title and author; the story's tests are recorded after the repository gate; verify and approve refuse a proposal whose recorded test failed; approve merges into the local branch only; --test on an app is refused.
Acceptance: the contract's lint passes (bashy dag -f dag.md check); the contract's check passes on the gate host with the new assertions and the existing S-01 to S-32 unchanged; no product code changes except tests split for citing.
Tests: the contract's own check. Judge: none planned; tests and assertions carry it. Size: 2 points.
Not in this item: assertions for undo after approval and for rework (their own stories add them).
Design: docs/sprint-931-master-execution-plan.md
