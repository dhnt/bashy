---
id: c4d61598271b
kind: bug
title: 'git settings: a name on the same line as its section is rejected'
seq: 1798146262
status: todo
priority: p3
created: 2026-12-29T14:07:43.769971Z
---

Found 29 Dec with git's own suite (t4202, 62 and 142), Sprint 980. A settings file with '[log] decorate' on one line is valid in git (name after the section header, without '=' it means true). bashy git stops every command in that repository with 'fatal: 6:7: expected EOL, EOF, or comment', exit 128, nothing changed. Cause: the settings parser that go-git uses accepts a name only on a line of its own. Older than Sprint 980. Repair: accept the form when reading; keep the line as it is when writing. The message should name the file. Test: read, change another name, compare with real git.
