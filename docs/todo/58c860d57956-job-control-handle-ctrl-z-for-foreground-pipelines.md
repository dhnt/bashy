---
id: 58c860d57956
kind: task
title: Job control • handle Ctrl-Z for foreground pipelines and compound commands
seq: 5159
status: todo
priority: p2
created: 2026-12-24T05:42:15.804933Z
---

Follow-up to 4b3e2015164a. A foreground pipeline can hang on Ctrl-Z, and a following Ctrl-C can terminate the shell. Cover compound commands as well. Compare with GNU Bash 5.3 under a bounded PTY. Check return of the terminal, status, jobs, fg and bg, and that Ctrl-C leaves the shell usable. Keep job control off unchanged.
