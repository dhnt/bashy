---
id: c6f61ac395d1
kind: bug
title: The Today judge builds from a fresh copy and says why it fails
seq: 1798146188
status: todo
priority: p2
labels:
    - today
created: 2026-12-27T18:59:05.688165Z
sprint: 993
sprint_id: 5fca3775-c6dd-5fc2-a19b-94f869f1d394
sprint_title: Today and long-running agents
---

Found 2026-12-27. In a fresh copy of bashy the judge stops with a bare "No such file" because the examples submodule is not filled, and with "go: command not found" when Go is not on PATH; neither says how to fix it. One full run takes about 45 minutes on a development Mac because each assertion builds its own test program. A contract line that names a bashy package by its import path fails with only "FAIL NAME".
Accept: the source step fills what the build needs; each of the three cases names the cause and the fix; test programs are built once per package and reused.
