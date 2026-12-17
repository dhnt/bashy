---
id: cd81c6c34866
kind: bug
title: run_tool passes ~ and $HOME literally, and todo --base-dir on a missing folder answers 'no issue in the register'
seq: 4757
status: todo
priority: p2
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-17T16:48:59.190383Z
---

Found by Sprint 916 R1, 2026-12-17, from dots in the browser, row SM4. 'bashy todo --base-dir ~/PATH prepare ID' through run_tool answered: 'bashy todo: no issue "43876d94a975" in the register (`bashy issue list`)'. The same happens locally when the tilde is quoted. Cause: the arguments reach bashy with no shell expansion, and a --base-dir that does not exist is not reported as such. It worked on the second try with the absolute path. Wanted: todo names the missing --base-dir folder as the cause, and run_tool expands a leading ~ for the host user or says it does not. Record: docs/sprint-916-remote-steering-record.md.
