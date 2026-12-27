---
id: 19c71312e4ea
kind: bug
title: Ycode rebind test treats an unsettled turn as complete after its deadline
seq: 1798146089
status: done
priority: p1
labels:
    - ycode
    - test
created: 2026-12-26T11:47:28.805691Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T12:06:59.208947Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T12:06:37.958465Z
---

TestRestoredBindingDispatchesDeclaredActionsOnIt failed unchanged under go test -short -race on ycode a8c151f2 at 21.06s and 993af11b at 21.33s. In pkg/ycodecli/tui_rebind_test.go answer uses one 20s context for the turn and Settle, then ignores a false result. The next /config hits Busy at line 303. TempDir cleanup can also race a still-running writer. A private shortened deadline probe on both revisions observed settled=false, Busy=true and deadline exceeded. Use a bounded independent drain, surface the timeout and avoid advancing the fixture before teardown. Keep the production guard that refuses a switch during a turn.
