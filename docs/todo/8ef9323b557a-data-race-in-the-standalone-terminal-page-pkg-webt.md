---
id: 8ef9323b557a
kind: bug
title: 'Data race in the standalone Terminal page: pkg/webterm/webterm.go:147 and :188 under -race'
seq: 1798146083
status: done
priority: p1
labels:
    - release
reporter: claude-opus5.5
created: 2026-12-26T10:28:59.175738Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T10:35:29.864669Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T10:33:06.700671Z
---

Found by claude-8e865c33 in the 0d54 security read (2026-12-26) with a -race run of a wider pkg/webconsole selection at yoke 2af9aebb. The race is in pkg/webterm/webterm.go:147 and :188 (standalone Terminal page), a file the 0d54 diff does not touch, so it predates 0d54. Root cause to be identified and recorded first: which two goroutines share which field. Fix where the cause lives, with a test that is red under -race before and green after. Fix before the next tag (known red tests are fixed, not deferred).
