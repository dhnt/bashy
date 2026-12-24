---
id: 9d277f8f27fb
kind: enhancement
title: Needs you by outpost with shared sign-in, copy, chain and request context
seq: 5018
status: todo
created: 2026-12-21T22:42:25.314039Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic (first, before the certification freeze), then bashy git parity 2'
---

Group by record outpost. One owner sign-in per outpost, approve or reject with optional note, copy command, show asker, chain and reason, expandable 100-word request shared with approve list/show. Test one and two outposts unattended. Prior art: dashboard renderNeeds and accounts copy, steward fixed login destination. Django (BSD-3-Clause) validates next. Adopt only the idea with a local allowlist, no external code. Prevent open redirects, CSRF on decisions and session fixation with fresh cookies.

TestNeedsContext exposed a product gap. RaiseNeed stores only sanitizePrompt(title), capped for terminal chrome, so long questions lose their ending before list/show or the board can expand them. Preserve the sanitized question separately when the prompt is clipped. The existing team route walks reporting roles, records skips and reserves risk tags. Display those roles and recorded holders without changing eligibility.

## Recovery in Sprint 973

Story dfdac63264a2 carries this work forward on cleanup-973-needs. See the [HITL contract](https://github.com/qiangli/bashy/commit/a965e54f) and the [board changes](https://github.com/qiangli/yoke/commit/d74df943) with [review corrections](https://github.com/qiangli/yoke/commit/e10afcdd).
