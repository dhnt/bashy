---
id: e23468d433a7
kind: feature
title: 'S929.4b bounded sprint, later parts: lock the reviewed fields, no story added to a running sprint, test-level default table, per-story review record'
seq: 4816
status: todo
priority: p3
labels:
    - workflow
created: 2026-12-18T21:05:19.835615Z
---

Split from S929.4 (7db3a0a4) at the Sprint 929 supervisor review, 2026-12-18; needs its own review first.
- Lock: after handoff the manager cannot change the judge, test level or hard stop, and cannot extend past the hard stop ('sprint extend' moves only the cutoff today).
- No story is added to a running sprint; the refusal names the backlog command. Not found in code on 2026-12-18 (searched yoke/pkg and bashy/internal for a refusal).
- A default table for the test level, as data: a surface with a CONTRACT.md runs its own judge; a change crossing modules or the wire gets limited integration; anything else unit tests; end-to-end only when the acceptance is a journey.
- The gate checks a review record per story: what was inspected, the trims with each split-off todo named, the sources for any uncertain point.
Reviewed 2026-12-18 (Sprint 930 supervisor review): one part taken as S930.2 (003144719ced): no story joins a supervised running sprint. The lock is already true by construction (yoke/pkg/weave: the plan is written only at the supervise handoff and carried by the baton; 'sprint extend' moves the cutoff, not the hard stop). The test-level table and the per-story review record are held until a sprint has been dispatched through 'sprint supervise' with the new flags.
