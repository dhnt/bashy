---
id: 48da18437c07
kind: test
title: 'Windows: 53 language tests of bash fail on the test machine; sort them into missing programs and real faults'
seq: 1798146226
status: todo
priority: p2
created: 2026-12-28T15:18:24.884593Z
---

28 Dec 2026, bash 0672f3f, go test ./polyglot on Windows with Go 1.27.5: 99 pass, 53 fail, 90 skip. The same 53 fail with the later repairs, so none is new.
clang, node, rustc and pwsh are not on the default PATH of that machine. Some tests start /bin/sh or need Unix executables. TestGoCommandInvocationBoundary compares a Windows folder name with its quoted form.
Wanted: each of the 53 named with its cause; tests that need an absent program skip and say so; real faults get their own story.
