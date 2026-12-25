---
id: 23a851449334
kind: bug
title: 'mv -b, cp -b, install -b, ln -fb: the backup overwrites the source and reports success'
seq: 1798146029
status: doing
priority: p0
labels:
    - coreutils
created: 2026-12-25T02:04:29.517992Z
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
---

Found 2026-12-24 while fixing 55f7ccc649cc; not started. In an empty folder: echo A >a; echo B >a~; mv -b a~ a. Seen: only a remains and holds "A"; "B" is gone, exit 0. The backup step removes or replaces a~, which is the source. cp -b and install -b lose "B" the same way, and so does ln -fb. Expected: both files untouched, exit 1. GNU 9.13 refuses for mv, cp and install ("backing up might destroy source"); its ln loses the file too.
