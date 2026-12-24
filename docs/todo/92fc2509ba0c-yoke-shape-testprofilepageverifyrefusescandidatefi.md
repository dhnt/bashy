---
id: 92fc2509ba0c
kind: test
title: 'yoke shape: TestProfilePageVerifyRefusesCandidateFixtures fails (pre-existing, reproduced on the base commit in Sprint 926 S4)'
seq: 4804
status: done
priority: p1
created: 2026-12-18T18:35:33.546212Z
assignee: agy-gemini4-carbon
sprint: 965
sprint_id: 7c1b26a0-ca02-54bb-b3d0-428d961badbe
sprint_title: 'Both demos work on current code: Riverside Bikes and the on-call elf (Santa Mode)'
points: 1
closed: 2026-12-24T07:15:24.197298Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-24T07:15:23.572596Z
---

MVP scope (2026-12-23, moved from Sprint 928; this part is what to do):

Still failing on 2026-12-23 on a development Mac, by name: TestProfilePageVerifyRefusesCandidateFixtures/invalid_card, with 'paired management read failed'; the other cases pass. Check the gate host first, then find the root cause: the test must not depend on the machine's own pairing.

## Original text

Sprint 926 S4 worker reproduced this failure on the base commit, so it predates 926. Root cause not yet investigated: run it alone (unit, time-boxed), compare with the last green evidence, fix where the cause lives.
