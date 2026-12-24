---
id: 61f551f50624
kind: bug
title: Process substitution through /dev/fd, passed on by the tools that start programs
seq: 5211
status: todo
priority: p1
labels:
    - sh
    - coreutils
    - macos
created: 2026-12-24T16:44:35.86074Z
---

After the release. On the Mac '<(cmd)' is a named pipe, and that has limits the fix of c5056207 cannot remove: (1) another program that reads it, /bin/cat for one, can miss the end of its input and wait for ever, never wrong data; (2) another program that writes to '>(cmd)' keeps the plain open, which a signal can interrupt; (3) above descriptor 1023 select cannot watch the pipe, so the shell's own read is a plain one again. GNU Bash uses an anonymous pipe named /dev/fd/N, which has none of these. What stands in the way: tools that run inside the shell (cat, timeout, nice, env, xargs, nohup, tried) get 'Bad file descriptor' for /dev/fd/63, because the shell's descriptors are its own table and those tools do not pass them to the programs they start. So: a shared way for coreutils and yoke tools to open and pass on the shell's descriptors, then /dev/fd in the engine. Decide too: a path kept in a variable after its command (works today), and no descriptor given to other programs. Test programs for the two macOS faults are in the engine tests (procsubst_signal_unix_test.go).
