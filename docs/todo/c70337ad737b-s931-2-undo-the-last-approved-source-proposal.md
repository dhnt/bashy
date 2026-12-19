---
id: c70337ad737b
kind: bug
title: S931.2 undo the last approved source proposal
seq: 4865
status: done
priority: p1
labels:
    - shaping
reporter: qiangli
created: 2026-12-19T00:41:19.378671Z
assignee: pool-aqdyp5przarg45i3
sprint: 931
sprint_id: 94a5a0b7-bb59-508e-b1f1-2eff812e2728
sprint_title: 'Shaping lane, round one: source proposals under contract, undo after approval, upgrade past landed work, rework'
closed: 2026-12-19T02:59:18.226147Z
closed_by: pool-aqdyp5przarg45i3
submitted_by: pool-aqdyp5przarg45i3
submitted: 2026-12-19T02:55:28.319191Z
parent: af103279daf5
---

Reviewed 2026-12-18 (Sprint 931 supervisor review); inspected at yoke a51845c6 and bashy 6599f085; rewritten as what remains.
Behaviour wanted. The last approved source proposal can be undone with one command, as a shaped app can. 'bashy shape undo src/REPO', when no proposal is open, returns the local branch to what it was before the last approved proposal, by a new commit on top; history is kept. If later commits sit on top of that proposal the undo is refused and names them. Undoing twice undoes the proposal before it. The proposal's record says it was undone, by whom and when.
Inspected: executeShapeSource (bashy/internal/agentos/shape_source.go) handles 'undo' by closing the newest OPEN proposal and errors with "no open source proposal" otherwise. MergePRForPrincipal (yoke/pkg/src/pr.go) merges the head into the local branch and records base_sha, merged_sha and merged_at on the proposal. 'bashy src revert REPO --apply' resets the whole local branch to pristine. A shaped app has UndoSealed and RestoreSealed (yoke/pkg/src/restore_sealed.go), which move a principal's line through the trusted gate; a managed source checkout has no such line. yoke's git package has no revert; upgrade.go applies patches with 'git apply' through ygit.Exec.
Contract first: the shape contract (after S931.1) gains the rule and one assertion per case: undo of the last approved proposal; refusal when later commits sit on top; undo with a proposal open still closes that one, as today; undo with nothing to undo names what to do.
Acceptance: unit tests for each case, cited by the contract; the live checkout's pristine branch never moves; the existing source-proposal tests pass unchanged.
Tests: unit, then the contract's check on the gate host. Judge: an independent review is planned (it reverses an approval and writes to the checkout the installed bashy runs from). Size: 3 points.
Not in this item: redo; undo of an older proposal under newer ones; undo across repositories (af103279).
Design: docs/sprint-931-master-execution-plan.md

pool-aqdyp5przarg45i3 rejected story c70337ad: Addressing claude-fable5.2 review: replace --apply with dry-run preview form in pr.go:661 and assert non-destructive wording in S-42 test
