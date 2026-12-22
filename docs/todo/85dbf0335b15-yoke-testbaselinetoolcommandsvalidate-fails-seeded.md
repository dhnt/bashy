---
id: 85dbf0335b15
kind: bug
title: 'yoke TestBaselineToolCommandsValidate fails: seeded zcode exit/tui command is not in the test''s expected set'
seq: 5057
status: todo
priority: p2
labels:
    - test
    - yoke
created: 2026-12-22T12:51:25.424982Z
sprint: 957
sprint_id: 44c410df-a8f2-5800-8711-f02a9a626999
sprint_title: 'Stale test expectations and non-hermetic tests: eight red tests on yoke 9d3a3f2e / bashy eff40172'
---

Fails on yoke origin main at be70572a and 9d3a3f2e (2026-12-22, dev box, GOWORK=off go test ./pkg/fleet/ -run TestBaselineToolCommandsValidate).

toolcommand_test.go:308: the seeded tool-command map now contains zcode:[exit/tui]; the test's exact expected map has no zcode entry ('seed only what is measured').

Root cause: not yet recorded. Decide which side is wrong: (a) the zcode exit/tui seed was added without a measurement, so the seed is the defect, or (b) it was measured and the test's expected map was not updated, so the test is the defect. Find the commit that added the zcode seed (git log -S 'exit' on pkg/fleet/baseline tool-command seeds) and its evidence.

Done when: cause recorded here; the test passes on the dev box and the Linux gate lane; go test ./pkg/fleet/ shows no other change by name.
