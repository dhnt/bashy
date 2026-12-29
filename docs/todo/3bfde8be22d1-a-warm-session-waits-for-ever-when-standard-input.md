---
id: 3bfde8be22d1
kind: bug
title: A warm session waits for ever when standard input stays open
seq: 1798146155
status: done
priority: p2
labels:
    - dhnt-lang
created: 2026-12-27T12:14:41.245083Z
assignee: codex-gpt6.3-astra
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T13:08:31.292924Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-28T12:46:00.282082Z
---

With BASHY_SESSION set, bashy -c "echo hi" reads all of its standard input before it sends the command (internal/agentos/session/session.go, Route). An agent harness often leaves standard input open, so the call never returns. Repeat: sleep 7 | BASHY_SESSION=SOCK bashy -c "echo hi" takes 7 s; with </dev/null it takes 0 s. Same on origin/main ffc2d3acd.
Done when: a command that does not read its input returns at once, and one that does still gets all of it.
