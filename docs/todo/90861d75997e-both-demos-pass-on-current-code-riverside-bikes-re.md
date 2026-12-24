---
id: 90861d75997e
kind: test
title: 'Both demos pass on current code: Riverside Bikes recipes and the on-call elf'
seq: 5122
status: done
priority: p1
created: 2026-12-23T21:31:06.143789Z
assignee: agy-gemini4-carbon
sprint: 965
sprint_id: 7c1b26a0-ca02-54bb-b3d0-428d961badbe
sprint_title: 'Both demos work on current code: Riverside Bikes and the on-call elf (Santa Mode)'
points: 5
closed: 2026-12-24T07:35:51.480348Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-24T07:35:49.971639Z
---

Run both demos on current code before changing anything, and record a result per named step.

- Riverside Bikes: bashy/tests/starter-gate-e2e, seated run in containers on the gate host (README there): recipes aoc, visitor-aoc, published. paid-work is story c9383707b94c.
- On-call elf: bashy --bashsharp examples/on-call-elf/demo.bsh on the gate host's Linux system. Without a model key use --no-steward and say so; the steward steps are then NOT_RUN, never passed. The Santa Mode parts (a price change tagged spend and an order deletion tagged destroy, both denied; the allowed shop change) are included.

Last recorded elf pass: 2026-12-17, 10 of 10. About 360 commits have landed in bashy, yoke and outpost since 12-18.

Fix only what broke, root cause first, with a test for each fix. A gap that is not small becomes a todo and is reported. Then repeat the failed parts on the final pins. The published tag openclaw-challenge-2026 is never moved.

Prior art: both demos and their runners exist; add no new runner.
