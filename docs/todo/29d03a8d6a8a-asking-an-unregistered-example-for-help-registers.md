---
id: 29d03a8d6a8a
kind: task
title: Asking an unregistered example for --help registers it in the person's settings
seq: 1798146354
status: todo
priority: p2
created: 2026-12-30T19:03:58.913297Z
---

Seen 2026-12-30: bashy klatch --help printed 'not registered; setting it up' and wrote a command and a skill entry into the settings. A help request must change nothing: print the example's help or name the register command. Expected: --help and -h of a shipped but unregistered example write no file; a test compares the settings before and after.
