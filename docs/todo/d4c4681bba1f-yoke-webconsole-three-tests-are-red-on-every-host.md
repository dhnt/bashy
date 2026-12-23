---
id: d4c4681bba1f
kind: bug
title: 'yoke webconsole: three tests are red on every host'
seq: 5135
status: todo
priority: p1
labels:
    - yoke
created: 2026-12-23T23:24:37.786236Z
sprint: 968
sprint_id: 0ee03783-2440-5f4f-94f5-1ee875e41726
sprint_title: 'Sprint board: clear system stats, one image each'
points: 2
---

Owner, 2026-12-23: file it and have zcode fix it. Found by zcode-glm-5.4 at yoke ac800ad8 during Sprint 968; the same with no change applied. Part of the wider list in 9f369f533538.

Class: test defect. Deliberate product changes left three pkg/webconsole tests behind.

1. TestRepairPipeline and TestWebconsoleOutOfScopeWishQueuesOnOwnerAndCoOwnerDecides never opt in to unattended shaping. yoke 5662b92a (2026-12-17) made it opt-in.
2. TestShapeSubmitOperatorCanSelectStory names sprint 564 but never creates its card in the isolated store its helper sets up. The claim became strict between 2026-12-15 and 2026-12-19. The sibling test in pkg/shape has that fixture.

Fix, tests only:
- The first two opt in inside the test's own fake home. The product default stays opt-in: one assertion that without the opt-in the same request is refused.
- The third creates sprint 564's card in its isolated store, the way the pkg/shape sibling does. The strict claim stays as it is.
- No product change, no skip, no known-failures entry. If a cause turns out to be a product defect, stop and say so.

Done when the three pass on the dev box and the Linux gate lane, and go test ./pkg/webconsole/ shows no other change by name.
