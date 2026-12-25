---
id: 92bc657ded13
kind: bug
title: 'Options that report success but can cost a file: tar -h, --backup=CONTROL, -S alone, rm --one-file-system, cp -a hard links'
seq: 1798146028
status: done
priority: p1
created: 2026-12-25T02:03:12.049691Z
assignee: agy-gemini4-carbon
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:43:25.572923Z
closed_by: claude-opus5.6
submitted_by: agy-gemini4-carbon
submitted: 2026-12-25T06:24:44.65925Z
---

From the list on 9ef9d04a2551 (Sprint 981), only the lines that can cost data or a result. Refuse, or correct where POSIX needs it; no new option. tar -h prints help and writes no archive; cp --backup=numbered run twice loses the older copy; cp, mv, install and ln -S make no backup; rm --one-file-system is ignored; cp -a and -d split hard links; cp -s -R writes broken links. Not started: queued after the ln and mv fix.
