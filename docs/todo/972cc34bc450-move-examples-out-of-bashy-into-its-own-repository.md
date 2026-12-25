---
id: 972cc34bc450
kind: feature
title: Move examples/ out of bashy into its own repository
seq: 1798146051
status: todo
priority: "2"
created: 2026-12-25T11:09:30.858619Z
sprint: 984
sprint_id: 26b3c153-cfd9-5bee-a86e-a29506091dac
sprint_title: 'Test survey and examples repo: fewer, faster tests; examples in their own repository'
---

Owner, 2026-12-25: refactor and extract examples/ into its own repo. Not started; the owner said it is for later.

Measured at the rc.61 candidate: 1588 files, 32 MB, 77 Go modules, 108 folders. Not loose from bashy: examples are embedded in the program (internal/agentos/adapterembed: storefront, professional, club, artisan, household, today, table, desk and more), 23 other Go source files and 50 test files name examples/, and 66 files in bashy and about 99 in the umbrella link to it.

This is a mass change: written plan first, approved by the owner. The plan decides:
1. What ships inside bashy (Today, Table, Desk, the starters) and stays or becomes a versioned dependency, and what is a pure example and moves.
2. How bashy finds an example afterwards (src fetch, find.py, the example guide), offline too, and how an installed older version keeps working.
3. How history is kept, how links and pins move, and the way back.
4. Where the example tests run; their failures do not hold a bashy release (owner, 2026-12-25).
Needs the owner: the name of the new public repository and the yes to create it.
Acceptance: bashy builds, installs and passes its tests without the examples folder; every shipped app still installs and updates; old links lead somewhere.
