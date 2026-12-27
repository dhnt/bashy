---
id: b7c040e3072c
kind: bug
title: On Windows a source PR's test runs in cmd.exe, not in bashy's shell
seq: 1798146122
status: todo
priority: p2
labels:
    - windows
created: 2026-12-27T00:25:49.344348Z
---

Seen while reviewing codex's Windows fixture repairs. yoke pkg/src/pr.go:325 and core_repair.go:114 start 'cmd /C' for the test command on Windows; macOS and Linux run it in a POSIX shell. So the same 'src pr --test' line works on one machine and not on the other: true, false, [ ] and export are not there in cmd. Expected: one behaviour on every machine, bashy's own shell. Note the comment at pr.go:331: the scrubbed PATH, HOME and TMPDIR are skipped for cmd, so the change must also bring that containment to Windows. Test: one test line with [ ] and && passes on all three systems.
