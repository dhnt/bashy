---
id: 4b3e2015164a
kind: bug
title: 'bash: a foreground command that stops (Ctrl-Z, SIGTSTP, SIGTTIN, SIGTTOU, SIGSTOP) hangs the shell'
seq: 5156
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T05:29:23.362464Z
---

GitHub issue: qiangli/bashy 8. Reproduced 2026-12-23 on Linux and macOS at bashy main 9de61f13.
In a terminal: `bash -c "set -m; /bin/sh -c 'kill -TSTP \$\$; echo resumed'; echo st=\$?"`. GNU Bash 5.3 prints "[1]+  Stopped ..." and st=148 at once (147 STOP, 149 TTIN, 150 TTOU). bashy prints nothing and waits for ever. The same with `-m`, and in an interactive shell. Without job control, and for a background job that stops, bashy is right.
Cause: waitExecCmd (interp/os_unix.go) uses WUNTRACED only for a background job with job control; a foreground command goes to cmd.Wait, which returns only on exit.
Wanted, under job control: the wait returns on a stop, the command becomes a stopped job, the shell takes the terminal back, $? is 128+signal, and jobs, fg and bg work on it. Cover a pipeline and a compound command too, or say plainly what stays open. Each test in a pseudo-terminal with a limit of a few seconds. Compare with GNU Bash 5.3. No change without job control. The Bash gate must stay 86/86 in both modes.
The private ed run named in the issue is a later certification step; do not claim it.
