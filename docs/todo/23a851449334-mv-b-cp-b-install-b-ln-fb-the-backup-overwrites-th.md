---
id: 23a851449334
kind: bug
title: 'mv -b, cp -b, install -b, ln -fb: the backup overwrites the source and reports success'
seq: 1798146029
status: done
priority: p0
labels:
    - coreutils
created: 2026-12-25T02:04:29.517992Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:43:45.323218Z
closed_by: claude-opus5.6
---

Found 2026-12-24 while fixing 55f7ccc649cc; not started. In an empty folder: echo A >a; echo B >a~; mv -b a~ a. Seen: only a remains and holds "A"; "B" is gone, exit 0. The backup step removes or replaces a~, which is the source. cp -b and install -b lose "B" the same way, and so does ln -fb. Expected: both files untouched, exit 1. GNU 9.13 refuses for mv, cp and install ("backing up might destroy source"); its ln loses the file too.

## Root cause and fix 2026-12-24

Product defect: the backup name was never compared with the source, so making the backup destroyed the source before it was used. `mv`, `cp`, `install` and `ln` now refuse, before anything is removed or renamed, when the backup name is the source or the file the source's links lead to. Numbered backups are unaffected. This is stricter than GNU 9.13, which still loses the file with `ln`, and when `a~` is a symlink. POSIX has no backup option, so its text does not apply.

Evidence: 16 new cases failed on the old code and pass now. The whole Mac suite equals the base (cd738ac0) by test name; TestEnvChdirArgv0AndSplitString fails on both. The four tools' tests pass on Linux as an ordinary user.

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

Code: coreutils branch `s982-file-loss` (0f60df44), reviewed, not on main. Suite equal to its base by test name on a Mac; the four tools' tests pass on Linux.

Still to do: tests on Linux and Windows, the pin round, the comparison with rc.60. Order: docs/plan-after-rc60-defects.md, Resume here.
