---
id: ce879d6b019b
kind: feature
title: An annotation may stand above a command, not only above a function
seq: 1798146161
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T14:03:32.484325Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T12:40:22.377083Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T16:36:13.429572Z
---

A stack of annotations above a command applies where the command stands. The interpreter deliberately runs it in place, without adding a function frame.

Done when:
1. Decorators apply to the whole line below, including && and ||. A pipeline stage keeps its own stack. Blocks, branches, loops and subshells keep their normal context.
2. declare, local, return, shift and set retain the scope and positional arguments of the surrounding command. Trailing checks run at the end of the enclosing list. Other annotations require a target.
3. Plain Bash and @name() function definitions above a compound command retain their meaning.
4. The published grammars, fixtures and language guide agree.
5. A misplaced annotation gives a diagnostic explaining where it belongs.

The original syntax-error restriction assumed a function wrapper. The current interpreter and its scope tests explicitly preserve the calling frame. The guide documents trailing checks and line scope.
