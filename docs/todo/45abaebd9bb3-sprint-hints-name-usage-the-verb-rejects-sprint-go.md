---
id: 45abaebd9bb3
kind: bug
title: 'sprint hints name usage the verb rejects: ''sprint goal add N --story ID'' needs --id and --text; ''sprint end'' refusal says ''sprint stop N again (--force ...)'''
seq: 4957
status: todo
priority: p2
labels:
    - sprint
reporter: claude-opus5.5
created: 2026-12-21T10:17:50.666766Z
---

Seen 2026-12-21 on the new dev machine (installed bashy dev 7a203eb and earlier). (1) 'bashy sprint show N' prints 'link with `bashy sprint goal add N --story <id>`'; run as written, it fails with 'sprint goal add: --id and --text are required'. (2) After 'sprint end N' refuses because repos are not wrapped up, it says 'then `sprint stop N` again (--force records it unwrapped)', but the command run was 'sprint end', and 'sprint end --help' says there is deliberately no --force. Expected: each hint is a command that runs as written (owner rule: every error says how to fix it). Test: run each printed hint.
