---
id: deacce78714d
kind: feature
title: 'A check is written as a command, without quotes: @require(test -s out)'
seq: 1798146175
status: submitted
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T18:17:05.861334Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T19:00:36.745331Z
---

A check is text in quotes, @require("test \"$(git branch --show-current)\" = main"), and the quotes inside it must be escaped. Agents get this wrong, and write the check as the command that it is: @require(test "$(git branch --show-current)" = main). Bash# refuses the whole script.

Done when:
1. @require(COMMAND) and @ensure(COMMAND) take any command as it would stand on a line: lists with && and ||, pipes, [ ], [[ ]], !, functions, substitutions. Quoted checks and several checks separated by commas mean what they did.
2. It has its value at the time of the check, as a quoted one, and the messages show it as written.
3. Printing gives the same form again. Other decorators are read as before, and so is plain bash.
4. The help and docs/decorators.md show this form first.
