---
id: 853203c0bd7c
kind: bug
title: External tools inherit two unrelated pipe pairs from bashy
seq: 1798146116
status: todo
priority: p3
created: 2026-12-26T22:48:18.115954Z
---

Seen by zcode with lsof on macOS while rechecking s990-integration efad2179; the same on the older build 7704d155. A tool started through bashy has descriptors 7 to 10 open: two complete pipe pairs it has no use for. No failure seen. Not yet known: which code opens them without close-on-exec, or whether they come from the shell that ran the check.
