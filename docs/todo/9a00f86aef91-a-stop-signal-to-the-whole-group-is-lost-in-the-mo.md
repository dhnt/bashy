---
id: 9a00f86aef91
kind: bug
title: A stop signal to the whole group is lost in the moment before an external tool's process exists
seq: 1798146115
status: todo
priority: p2
created: 2026-12-26T22:48:17.212127Z
---

Found by zcode's recheck of bashy s990-integration efad2179, now merged to main (c592cf69). SIGTERM to the process group of 'bashy TOOL', landing after bashy created the tool command and before the tool is forked, is lost: bashy waits and the tool runs on. Measured on macOS: 2 of 231 group stops around start-up; older than the ready-pipe fix (2 of 150 on 7704d155). Cause: yoke pkg/binmgr/command.go marks the tool started in Command(), before Start; bashy optional_ext_sig_unix.go optionalChildContext then takes it that the group already reached the tool and does not cancel. Direction: treat the tool as started only once its process exists, or keep cancelling until Start has returned. Trap: a signal between fork and that mark must not reach the tool twice. Acceptance: a test that holds the start between the two points, red before; 0 lost and 0 doubled in 200 group stops. Workaround: stop it again.
