---
id: ba584f7ee987
kind: bug
title: Diagnose intermittent managed OpenCode startup error before the first prompt
seq: 4934
status: todo
priority: p1
created: 2026-12-20T11:40:21.628234Z
---

OpenCode 1.18.35 exited 1 before the prompt in two interactive sessions and prior pool launches. The PTY reports “Unexpected server error. Check server logs for details.” The same managed binary reached the prompt on retry. Capture vendor --print-logs at the next failing launch in private scratch, compare the working directory and service state with a passing launch, and establish the cause before changing the pin or configuration. Keep logs private and record only a sanitized diagnosis.
