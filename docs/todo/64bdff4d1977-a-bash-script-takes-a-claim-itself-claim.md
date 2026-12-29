---
id: 64bdff4d1977
kind: feature
title: 'A Bash# script takes a claim itself: @claim'
seq: 1798146162
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T15:24:25.017483Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T12:30:47.828998Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T17:23:03.716109Z
---

Two agents that change the same folder take turns with "bashy claim NAME -- COMMAND". Around a script this needs a second script or a command that starts itself, and a script that is held to a list of files cannot call it.

@claim("path:$PWD", wait: "5m") above a function or a command holds the claim while it runs, with the same ledger, queue and kernel lock as the command, and gives it back when it ends in any way.

Done when:
1. Two scripts with the same claim run one after the other; the second waits, and ends with status 9 without having done anything when the wait is over.
2. The claim is given back after a failure, exit, a signal and a refused step. Checks inside it are made before it is given back.
3. A claim inside the same claim does not wait for itself.
4. It works under "# Writes only:" and for a worker in the sandbox of its vendor.
5. bashy inspect decorators, --bashsharp --help and docs/decorators.md say so.
