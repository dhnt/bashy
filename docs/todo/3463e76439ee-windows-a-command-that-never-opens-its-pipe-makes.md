---
id: 3463e76439ee
kind: bug
title: 'Windows: a command that never opens its <(...) pipe makes wait hang for ever'
seq: 1798146081
status: todo
priority: p2
created: 2026-12-26T09:26:25.950272Z
---

Found 2026-12-26 on the Windows QA machine, the same in rc.61 and in the newest private build.
Red: `nosuch <(echo hi) 2>/dev/null; wait; echo done` never prints done. With a reader, `cat <(echo hi) >/dev/null; wait; echo done` is fine.
Expected, as on Linux and macOS: when the command that was given the pipe has ended without opening it, the substitution is ended (its writer gets a broken pipe) and wait returns.
Place to look: interp/procsubst_windows.go in github.com/qiangli/bash, the server side waits for a client that will not come.
Test: the case above, a command that exists but ignores its argument, and two substitutions of which one is read.
