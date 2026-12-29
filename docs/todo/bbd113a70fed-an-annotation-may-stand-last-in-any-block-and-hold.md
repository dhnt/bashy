---
id: bbd113a70fed
kind: feature
title: An annotation may stand last in any block, and holds for the whole line below it
seq: 1798146171
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T17:39:16.371255Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
closed: 2026-12-28T11:40:27.436907Z
closed_by: pool-ynrqda2p6kzkttx6
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T19:00:32.636427Z
---

Agents write a block, put the steps in it and a check as its last line; Bash# refuses the whole script, though a check may stand last in a file. And an annotation above "git add x && git commit -m y" holds only for "git add x": a check on the commit is made before the commit.

Done when:
1. A stack of annotations with an argument may stand last in any list of commands (block, function body, subshell, command substitution, branch, loop, case item); its checks are made there. "@name()" alone stays bash's own function head.
2. An annotation above a command holds for the whole line below it, with what follows && and ||. In a pipe it holds for its own part, as before.
3. Plain bash is read as before.
4. The published grammar, its fixtures, the printer and the language documents say the same.
