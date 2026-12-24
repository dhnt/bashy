---
id: f77e7a6143fb
kind: task
title: Publish bashy rc.60 and the outpost release, with QA per platform
seq: 5174
status: todo
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T07:23:39.096893Z
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
---

Route: kb page bashy-release-and-promotion-the-route-from-frozen-candidate-to-p. Dist on the gate host, local receipt, one release build, tier smoke on Linux, macOS and Windows, then promotion.
- A product failure in tier smoke blocks promotion.
- The release notes ask people to update, in neutral wording, and list the known limits (POSIX certification still open).
- The outpost version number is set at the freeze from its own tags.
