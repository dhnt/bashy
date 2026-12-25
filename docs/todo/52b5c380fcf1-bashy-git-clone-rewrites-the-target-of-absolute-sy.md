---
id: 52b5c380fcf1
kind: bug
title: bashy git clone rewrites the target of absolute symlinks
seq: 1798146055
status: todo
priority: p2
labels:
    - git
created: 2026-12-25T17:19:09.735991Z
---

Seen 2026-12-25 with rc.61: after bashy git clone URL DIR, two tracked absolute symlinks pointed to DIR/<original absolute path>, so the fresh clone showed them as modified. Expected: link targets kept byte for byte, as with git. Root cause not investigated.
