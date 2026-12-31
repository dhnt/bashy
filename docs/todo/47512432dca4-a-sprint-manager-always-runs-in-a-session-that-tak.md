---
id: 47512432dca4
kind: bug
title: A sprint manager always runs in a session that takes messages
seq: 1798146419
status: todo
priority: p1
created: 2026-12-31T09:52:54.092378Z
sprint: 1014
sprint_id: 62396cc3-9ec8-552e-bb1c-57757e6eb251
sprint_title: 'Set up the team on a computer: who does what, by level'
---

Owner's rule, 2026-12-31: a person must be able to chat with every sprint manager, the steward and the personal assistant. Workers need no chat; the person asks their manager.

Found: several managers ran only as background jobs (bashy chat --agent NAME --instruction ...). Such a job takes no messages and has no terminal, so nobody could write to them. Taking a sprint's seat from such a job is accepted without a word.

Wanted (smallest change): taking or handing over a sprint manager's seat from a one-shot is refused, and the error names the command that starts the same member in a session that takes messages. The steward and the assistant likewise. The shipped rules for managers say the same. Workers may stay one-shots.

Check: a one-shot that takes a sprint is refused with that command; a session is accepted, and the Team page's chat link of that manager opens with the message box. Contract case first (chain-of-command). Related: f923072b9a55 (sprint instruct cannot reach a pool-leased manager), de0648f8ed94 (chat link).
