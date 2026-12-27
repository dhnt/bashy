---
id: 17091f935565
kind: task
title: 'Windows: bashy timeout cannot start bashy''s own tools (timeout 5 sleep 1 gives 127)'
seq: 1798146109
status: todo
priority: p1
created: 2026-12-26T21:44:31.235688Z
---

Product fault, old: same in the bashy installed on the Windows host (24 December) and on main a8134ea5, by -c and as front door. Expected: timeout 5 sleep 1 runs, as on macOS and Linux. Got: timeout: failed to run command 'sleep': No such file or directory, exit 127; the same with seq. timeout 5 cmd.exe /c echo hi works. Cause: coreutils cmds/timeout/timeout.go asks rc.ResolveCommand for a program file. macOS and Linux have /bin/sleep; Windows has no such file, and bashy's own copy is not offered. Other tools that start a command (nice, nohup, env, xargs, watch) are probably the same: not checked. Found by TestOptionalFrontDoorPassesExitAndSignal.
