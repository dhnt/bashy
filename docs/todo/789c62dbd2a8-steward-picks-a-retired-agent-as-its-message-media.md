---
id: 789c62dbd2a8
kind: bug
title: steward picks a retired agent as its message mediator (ycode-glm-5.2), so every triage of incoming messages fails
seq: 4504
status: todo
priority: p1
labels:
    - steward
reporter: claude-fable5.2
created: 2026-12-15T18:39:23.692969Z
---

Seen 2026-12-15, build 8c45b64, steward started with the default --mediator at band 2. Start log: 'mediator ycode-glm-5.2 (ycode:glm-5.2, L2) will triage new messages'. On the first message: 'mediator ycode-glm-5.2 did not answer (agent ycode-glm-5.2 retired; use ycode-glm-5.3, exit 2)'. The steward still delivered the notice itself, so nothing was lost, but the cheap pre-sort never runs. Expected: the selection skips retired agents, the same way the steward's own selection skips an agent the budget gate would block. Not root-caused.
