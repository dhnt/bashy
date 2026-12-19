---
id: e26dd04944ef
kind: bug
title: S931.3 src upgrade moves past a local commit that upstream carries and then changed
seq: 4868
status: done
priority: p2
labels:
    - shaping
created: 2026-12-19T01:19:43.160095Z
assignee: pool-aqdyp5przarg45i3
sprint: 931
sprint_id: 94a5a0b7-bb59-508e-b1f1-2eff812e2728
sprint_title: 'Shaping lane, round one: source proposals under contract, undo after approval, upgrade past landed work, rework'
closed: 2026-12-19T03:10:18.227167Z
closed_by: pool-aqdyp5przarg45i3
submitted_by: pool-aqdyp5przarg45i3
submitted: 2026-12-19T03:07:22.067622Z
---

Reviewed 2026-12-18 (Sprint 931 supervisor review); inspected at yoke a51845c6 and bashy 6599f085; rewritten as what remains. The todo as first filed overstated the gap; corrected here.
Behaviour wanted. 'bashy src upgrade REPO COMMIT' moves a copy forward past a local commit whose change the new base already carries, even when the base has changed the same lines again since.
Inspected: upgradeCheckout (yoke/pkg/src/upgrade.go) replays each local commit onto the new base. It ALREADY skips a commit the release carries (patchUpstream) and drops a replay that comes out empty. patchUpstream compares each touched file at the local commit with the same file at the new base and needs them identical. On 2026-12-18 the local commit effdaa1c had reached yoke main as c84869d2, and 37f39d2d then changed pkg/todo/cli.go again; the files were no longer identical, the patch no longer applied, and the upgrade aborted. The way out was 'bashy src revert yoke --apply', which drops every local commit.
Change (just enough): before replaying a local commit, also treat it as carried when a commit between the old and the new base has the same change (the same diff to the same files). The upgrade says which local commits it dropped as already upstream.
Acceptance: unit tests in yoke/pkg/src: a local commit that reached upstream unchanged and was then modified upstream is dropped and the upgrade succeeds; a local commit with a different change to the same lines still aborts with the conflict named, as today; a local commit not upstream is still replayed; the result names what was dropped.
Tests: unit. Judge: an independent review is planned (a wrong match drops approved work from the local branch). Size: 2 points.
Not in this item: any contract assertion ('bashy src' has no contracted surface; say so in the plan); recognising a change that was squashed or rewritten upstream.
Design: docs/sprint-931-master-execution-plan.md

pool-aqdyp5przarg45i3 rejected story e26dd049: Addressing claude-fable5.2 Round 1 review: try git apply first and consult carried upstream digests only when apply fails
