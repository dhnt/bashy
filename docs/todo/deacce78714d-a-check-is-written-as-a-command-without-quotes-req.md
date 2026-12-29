---
id: deacce78714d
kind: feature
title: 'A check is written as a command, without quotes: @require(test -s out)'
seq: 1798146175
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T18:17:05.861334Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T12:30:45.709088Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T19:00:36.745331Z
---

A check is text in quotes, @require("test \"$(git branch --show-current)\" = main"), and the quotes inside it must be escaped. Agents get this wrong, and write the check as the command that it is: @require(test "$(git branch --show-current)" = main). Bash# refuses the whole script.

Done when:
1. @require(COMMAND) and @ensure(COMMAND) take any command as it would stand on a line: lists with && and ||, pipes, [ ], [[ ]], !, functions, substitutions. Quoted checks and several checks separated by commas mean what they did.
2. It has its value at the time of the check, as a quoted one, and the messages show it as written.
3. Printing gives the same form again. Other decorators are read as before, and so is plain bash.
4. The help and docs/decorators.md show this form first.
