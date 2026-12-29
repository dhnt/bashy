---
id: f7368fd57f2b
kind: bug
title: bashy skill run ends with 1 when a check of the skill fails, not with 3
seq: 1798146225
status: todo
priority: p2
created: 2026-12-28T14:40:55.023148Z
---

Seen 2026-12-28 with the installed trial build. A Bash# script run directly ends with 3 after a failed @require or @ensure. The same script run as a skill (bashy skill run NAME) prints 'exit: 3' in its report, but the command itself ends with 1. A caller that looks only at the status cannot tell a failed check from any other error.

Wanted: bashy skill run passes on 3, 9 and 126 of its script, or the documentation says plainly why not.
Check: a skill with a failing @require, one that does not get its turn, and one that breaks its write limit; compare the status with the direct run.
