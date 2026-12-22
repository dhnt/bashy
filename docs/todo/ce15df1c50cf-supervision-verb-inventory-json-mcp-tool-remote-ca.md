---
id: ce15df1c50cf
kind: task
title: 'Supervision verb inventory: --json, MCP tool, remote callable, effects for every verb the cycle uses'
seq: 5043
status: todo
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:56.241739Z
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
---

For every verb the remote supervision cycle uses, record: --json? MCP tool? callable remotely through offer and remote call today? effects declared? Verbs: chat sessions, start a session, steer, command, interrupt, grant, timeline; mb send and inbox; sprint board, show, agenda, monitor; todo; claim list; approve list/show/allow; ask; weave list; supervise; reading a session's report. Each "no" becomes a todo attached here.
`bashy supervise` has no sub-commands today (one flag form, local fleet only): state what remote supervision adds to it or which existing verbs it composes. Do not design a second control surface.
Derived from the retrospective (story 1):
- chat sessions (--json) shows, per session, its current log and the agent tools installed on its host (the supervisor guessed wrong twice).
- A gate or judge run on a claimed gate host (for example `bashy dag -f shapeware/X/dag.md test`) can be requested by a manager and its record returned; today a session hands over commands and waits (codex needs-you report).
- mb send and post report a read state in --json, not only "no read evidence".
