---
id: 79f6386f45fa
kind: task
title: 'Terminal page test fails now and then: probe typed before the new size reached the shell'
seq: 1798146360
status: todo
created: 2026-12-30T19:44:45.551585Z
---

TestStandaloneTerminalBrowser (pkg/webconsole/today_terminal_dom_test.go:136). Linux, 2026-12-30: 1 failure in the contract run under load; repeated: published a08d309b fails the same way (run 5), new version 25 of 25 pass. Cause: the test types right after viewer.cols changed in the browser, the shell still has the old size. Fix in the test: ask for the size again until it matches, no longer time limit.
