---
id: 447f4ccdfc52
kind: bug
title: 'An agent known only by bashy instance open: cannot release its own claim, and the commit guard is off'
seq: 1798146151
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T11:25:52.272383Z
assignee: codex-gpt6.3-astra
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T13:08:28.777997Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-28T12:45:59.429425Z
---

Found 2026-12-27 in an isolated home, installed v1.0.0-rc.64-dev.
1. In plain bash with no vendor session id: eval "$(bashy instance open claude:sonnet5)"; bashy claim path:X; bashy claim release path:X -> "already holds", exit 1. Every call gets a new episode. With BASHY_EPISODE set it works.
2. With BASHY_INSTANCE and BASHY_PRINCIPAL set but no vendor marker (CLAUDECODE, CODEX_THREAD_ID), `bashy git commit` in a project claimed by another agent succeeds. With a marker it is refused with exit 9. coordEnabled() asks only DetectAgent().
3. `bashy claim TARGET` on a conflict exits 1; the help says 9.
Done when an opened instance alone gives a stable holder and turns the guard on, and the status matches the help. A person in a plain terminal stays unguarded.
