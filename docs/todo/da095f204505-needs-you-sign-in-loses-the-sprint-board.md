---
id: da095f204505
kind: bug
title: Needs you sign-in loses the sprint board
seq: 5017
status: done
created: 2026-12-21T22:42:10.580436Z
assignee: codex-gpt6.3-astra
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T08:39:32.177162Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T08:38:14.408369Z
---

Product defect. dashboard.js links to bare login, renderLogin posts no destination and handleLogin sends success to / or the steward app. Loopback with no store also redirects to / without minting an owner session. Return to the mounted sprint board alert after authentication, allow only the fixed local destination and verify paired devices remain read-only.

## Recovery in Sprint 973

Story dfdac63264a2 carries this work forward on cleanup-973-needs. See the [HITL contract](https://github.com/qiangli/bashy/commit/a965e54f) and the [board changes](https://github.com/qiangli/yoke/commit/d74df943) with [review corrections](https://github.com/qiangli/yoke/commit/e10afcdd).

Originally filed in Sprint 952. Delivered in yoke fbec0b82 and 7467bc70 and Bashy 4d9856e2 and dd719c37. The focused webconsole, ask, team and git tests and all 13 browser cases passed. Awaiting Sprint 973 acceptance.
