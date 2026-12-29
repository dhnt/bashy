---
id: 00e377f44733
kind: bug
title: A limited script that was stopped must not end with success
seq: 1798146149
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T11:20:35.452351Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
closed: 2026-12-28T11:40:24.621233Z
closed_by: pool-ynrqda2p6kzkttx6
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T12:35:04.50846Z
---

Reproduced 2026-12-27 on the installed bashy (v1.0.0-rc.64-dev):

    @guard(effects: "read")
    f() { echo hi > "$1"; echo "after"; }
    f "$@"
    echo "end"

The write is refused and nothing changes, but the script prints "after" and "end" and exits 0. The next agent can take that for done.

Done when: a script in which a limit refused anything ends with a non-zero status of its own, documented and distinct from an ordinary failure, also when the refused step is inside a pipeline, a subshell, a command substitution, or followed by "|| true"; a script with no refusal keeps its status; plain bash behavior without a guard is unchanged. Decide and record whether the script stops at the refusal or finishes and then reports it. The message says that a limit stopped the step, so that it is not read as a failed read.

## Also in saved skills (2026-12-27)

`bashy skill run` on a skill limited to read, whose body writes and then prints "totals ok" (contract trivially true): the write is refused, but the receipt says `valid: true` and the status is 0. Done when a refusal during the run makes the receipt invalid, names the refusal and ends non-zero; `skill learn` then rejects such a skill.
