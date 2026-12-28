---
id: 3bfde8be22d1
kind: bug
title: A warm session waits for ever when standard input stays open
seq: 1798146155
status: todo
priority: p2
labels:
    - dhnt-lang
created: 2026-12-27T12:14:41.245083Z
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
---

With BASHY_SESSION set, bashy -c "echo hi" reads all of its standard input before it sends the command (internal/agentos/session/session.go, Route). An agent harness often leaves standard input open, so the call never returns. Repeat: sleep 7 | BASHY_SESSION=SOCK bashy -c "echo hi" takes 7 s; with </dev/null it takes 0 s. Same on origin/main ffc2d3acd.
Done when: a command that does not read its input returns at once, and one that does still gets all of it.
