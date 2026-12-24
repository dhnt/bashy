---
id: 85dbf0335b15
kind: bug
title: 'yoke TestBaselineToolCommandsValidate fails: seeded zcode exit/tui command is not in the test''s expected set'
seq: 5057
status: done
priority: p2
labels:
    - test
    - yoke
created: 2026-12-22T12:51:25.424982Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 1
closed: 2026-12-24T03:01:05.248486Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:47.252128Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: still fails. Check against d91fb38d534e (zcode work in progress) before changing the seed.

## Original

Fails on yoke origin main at be70572a and 9d3a3f2e (2026-12-22, dev box, GOWORK=off go test ./pkg/fleet/ -run TestBaselineToolCommandsValidate).

toolcommand_test.go:308: the seeded tool-command map now contains zcode:[exit/tui]; the test's exact expected map has no zcode entry ('seed only what is measured').

Root cause: not yet recorded. Decide which side is wrong: (a) the zcode exit/tui seed was added without a measurement, so the seed is the defect, or (b) it was measured and the test's expected map was not updated, so the test is the defect. Find the commit that added the zcode seed (git log -S 'exit' on pkg/fleet/baseline tool-command seeds) and its evidence.

Done when: cause recorded here; the test passes on the dev box and the Linux gate lane; go test ./pkg/fleet/ shows no other change by name.
