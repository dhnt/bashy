---
id: da095f204505
kind: bug
title: Needs you sign-in loses the sprint board
seq: 5017
status: todo
created: 2026-12-21T22:42:10.580436Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic (first, before the certification freeze), then bashy git parity 2'
---

Product defect. dashboard.js links to bare login, renderLogin posts no destination and handleLogin sends success to / or the steward app. Loopback with no store also redirects to / without minting an owner session. Return to the mounted sprint board alert after authentication, allow only the fixed local destination and verify paired devices remain read-only.

## Recovery in Sprint 973

Story dfdac63264a2 carries this work forward on cleanup-973-needs. See the [HITL contract](https://github.com/qiangli/bashy/commit/a965e54f) and the [board changes](https://github.com/qiangli/yoke/commit/d74df943) with [review corrections](https://github.com/qiangli/yoke/commit/e10afcdd).
