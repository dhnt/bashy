---
id: 4b3e2015164a
kind: bug
title: 'bash: a foreground command that stops (Ctrl-Z, SIGTSTP, SIGTTIN, SIGTTOU, SIGSTOP) hangs the shell'
seq: 5156
status: done
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T05:29:23.362464Z
closed: 2026-12-24T07:58:45.264683Z
---

GitHub issue: qiangli/bashy 8. Reproduced 2026-12-23 on Linux and macOS at bashy main 9de61f13.
In a terminal: `bash -c "set -m; /bin/sh -c 'kill -TSTP \$\$; echo resumed'; echo st=\$?"`. GNU Bash 5.3 prints "[1]+  Stopped ..." and st=148 at once (147 STOP, 149 TTIN, 150 TTOU). bashy prints nothing and waits for ever. The same with `-m`, and in an interactive shell. Without job control, and for a background job that stops, bashy is right.
Cause: waitExecCmd (interp/os_unix.go) uses WUNTRACED only for a background job with job control; a foreground command goes to cmd.Wait, which returns only on exit.
Wanted, under job control: the wait returns on a stop, the command becomes a stopped job, the shell takes the terminal back, $? is 128+signal, and jobs, fg and bg work on it. Cover a pipeline and a compound command too, or say plainly what stays open. Each test in a pseudo-terminal with a limit of a few seconds. Compare with GNU Bash 5.3. No change without job control. The Bash gate must stay 86/86 in both modes.
The private ed run named in the issue is a later certification step; do not claim it.

## Resolution

The reviewer approved Bash b4ef522f and Bashy pin 944d4636. A stopped simple foreground job now returns the terminal to the shell and remains available to jobs, fg and bg. Interactive exit and Ctrl-D warn about stopped jobs. The earlier reproduction misattributed a non-interactive notice to GNU Bash 5.3. The 5.3 comparator returns the stop status silently for both -m and set -m.

All 15 bounded PTY cases matched GNU Bash 5.3. The sealed test-bash-gate on Bashy 3ab32242 with that Bash pin passed the same 86 named fixtures in both modes, with no failures, skips or timeouts. The rebased pin built and passed SrcPins and the 15 terminal cases again.

The container comparison failed TestRunnerRunConfirm cases 0159, 0226 and 0974 (musl differences) and 1908, 1936, 1937, 1938, 1939 and 1940 (root permissions) on both candidate and unchanged baab5746. All nine passed with non-root GNU Bash 5.3.0 and glibc. The private certification ed set awaits the next certification run. Pipelines and compound commands remain in 58c860d57956.
