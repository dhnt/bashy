---
id: 61923f25db1d
kind: bug
title: sprint supersede overwrites newer story edits with an old copy from another checkout
seq: 5125
status: todo
priority: p1
labels:
    - sprint
created: 2026-12-23T22:02:16.461295Z
---

Seen 2026-12-23 closing Sprint 952 by 967 (trigger goals). Eleven stories had already been moved from 952 to 967 in the main checkout, and committed. Older copies in another registered checkout still said sprint 952. The command reported "34 open stories backlog" for a sprint of 20, and wrote the old content into the main checkout: the 967 link, new priorities, points and triage notes were lost, and a story closed the same day (d96ecb8ee795) was open again. No warning. Restored from git; nothing lost only because it was committed first.

Same family: the board counts every copy of a story, so card counts are too high (952 showed 54 for 20 stories, 956 shows 19 todo for five).

Cause not yet found; start at yoke/pkg/weave/sprint_supersede.go and how it chooses among copies with the same story id.

Acceptance:
- One story id is one story on the board and in every sprint verb, whichever checkouts hold copies.
- supersede changes only stories whose current record still belongs to the old sprint, and never replaces a newer record with an older one. If copies disagree and it cannot tell which is newer, it stops and names both and the command to settle it.
- Test: a story moved to another sprint in one checkout, with a stale copy in a second; supersede leaves the moved story untouched.
