---
id: ce879d6b019b
kind: feature
title: An annotation may stand above a command, not only above a function
seq: 1798146161
status: submitted
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T14:03:32.484325Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T16:36:13.429572Z
---

Agents write a check directly above the command it is for: @ensure("test -s out") and on the next line the command. Bash# accepts an annotation only above a function, so the script ends with a syntax error.

Done when:
1. A stack of annotations directly above a command (simple command, pipe, block, if, loop, subshell) applies to that command, with the arguments, variables and line numbers of the place; what follows on the line (|| ..., && ...) sees its status.
2. What would mean something else inside a function (declare, local, return, shift, set) stays a syntax error, and so does a stack with nothing under it.
3. Plain bash is read as before; @name() above a compound command stays bash's own function definition.
4. The published grammar (delta.ebnf, delta.gbnf), its fixtures and the language documents say the same.
5. The message for a line that cannot be read says where such a line belongs.
