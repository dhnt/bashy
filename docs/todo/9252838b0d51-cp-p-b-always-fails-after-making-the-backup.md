---
id: 9252838b0d51
kind: bug
title: cp -P -b always fails after making the backup
seq: 1798146031
status: todo
priority: p2
labels:
    - coreutils
created: 2026-12-25T02:04:30.482624Z
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
---

Found 2026-12-24 while fixing 55f7ccc649cc; not started. In an empty folder: echo A >a; ln -s a l; cp -Pb l a. Seen: exit 1, "cannot remove a: No such file or directory"; a~ holds the content but a is not made. After the backup renames a, copySymlink still tries to remove it. Expected: a is the copied link and a~ the old file, exit 0.
