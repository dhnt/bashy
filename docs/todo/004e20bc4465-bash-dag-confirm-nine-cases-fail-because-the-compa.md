---
id: 004e20bc4465
kind: test
title: 'bash dag confirm: nine cases fail because the comparator container is root and musl'
seq: 5184
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T07:51:23.876308Z
---

Seen 2026-12-23 on the gate lane, the same nine on unchanged bash main baab5746: TestRunnerRunConfirm/0159, 0226, 0974, 1908, 1936, 1937, 1938, 1939, 1940. Every one is GNU Bash's own output differing from the table, not the interpreter's.

Cause: `dockexec bash:5.3` starts the Alpine image as root. Root passes the permission checks that 1908 and 1936-1940 expect to fail. 0159, 0226 and 0974 depend on glibc (strftime of an unknown format, a precision overflow, collating elements in a regular expression).

Fix: give the target a GNU Bash 5.3 comparator that runs as an ordinary user on glibc, pinned like the one the sealed gate uses. Do not skip the cases or change the table. Done when `bashy dag confirm` is green on the lane with all cases run.
