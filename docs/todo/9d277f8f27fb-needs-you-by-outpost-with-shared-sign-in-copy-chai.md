---
id: 9d277f8f27fb
kind: enhancement
title: Needs you by outpost with shared sign-in, copy, chain and request context
seq: 5018
status: done
created: 2026-12-21T22:42:25.314039Z
assignee: codex-gpt6.3-astra
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T08:39:29.727781Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T08:38:13.945287Z
---

Group by record outpost. One owner sign-in per outpost, approve or reject with optional note, copy command, show asker, chain and reason, expandable 100-word request shared with approve list/show. Test one and two outposts unattended. Prior art: dashboard renderNeeds and accounts copy, steward fixed login destination. Django (BSD-3-Clause) validates next. Adopt only the idea with a local allowlist, no external code. Prevent open redirects, CSRF on decisions and session fixation with fresh cookies.

TestNeedsContext exposed a product gap. RaiseNeed stores only sanitizePrompt(title), capped for terminal chrome, so long questions lose their ending before list/show or the board can expand them. Preserve the sanitized question separately when the prompt is clipped. The existing team route walks reporting roles, records skips and reserves risk tags. Display those roles and recorded holders without changing eligibility.

## Recovery in Sprint 973

Story dfdac63264a2 carries this work forward on cleanup-973-needs. See the [HITL contract](https://github.com/qiangli/bashy/commit/a965e54f) and the [board changes](https://github.com/qiangli/yoke/commit/d74df943) with [review corrections](https://github.com/qiangli/yoke/commit/e10afcdd).

Originally filed in Sprint 952. Delivered in yoke fbec0b82 and 7467bc70 and Bashy 4d9856e2 and dd719c37. The focused webconsole, ask, team and git tests and all 13 browser cases passed. Awaiting Sprint 973 acceptance.
