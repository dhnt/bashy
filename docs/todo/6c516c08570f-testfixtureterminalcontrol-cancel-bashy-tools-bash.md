---
id: 6c516c08570f
kind: task
title: TestFixtureTerminalControl/cancel (bashy tools/bash53suite) fails about 5 of 6 times on macOS
seq: 1798146086
status: todo
created: 2026-12-26T11:42:21.989108Z
---

Seen 2026-12-26 on bashy main 01789e9f and on the S990.1 branch, run with -count=6: 5 of 6 fail on each. foreground_unix_test.go:223: 'fixture did not publish pid at .../child.pid', about 1.2 s in. Not from Sprint 990. Root cause not investigated: find why the child never writes its pid within the limit before changing the limit. Linux not checked.

Checked again on main 1e9704e9 with a compiled test, 6 runs each. In a real terminal (`script`) it still fails, so the missing terminal is not the cause. In that check the `no-tty` case failed too, 6 of 6; in the ordinary `go test` run only `cancel` failed.
