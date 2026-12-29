---
id: 2c521f6fb66b
kind: bug
title: A limit must not refuse everyday commands that only read
seq: 1798146154
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T12:14:40.943647Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
closed: 2026-12-28T11:40:26.211297Z
closed_by: pool-ynrqda2p6kzkttx6
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T12:35:05.122164Z
---

Measured 2026-12-27 on origin/main ffc2d3acd: of 50 everyday lines (awk, find, xargs, shasum, git status ...) inside @guard(effects: "read,write"), 25 were refused, most because the name can start a program although this call does not.
Done when: awk, find, xargs, bc, sed, sh -c and plain system readers (md5, shasum, column, rev) are judged by their arguments under a limit written in the script; a call that cannot be read stays refused; the gateway cap decides as before; a list of ways around it stays refused; another vendor reviews it.
