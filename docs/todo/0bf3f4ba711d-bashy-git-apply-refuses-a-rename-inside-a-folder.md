---
id: 0bf3f4ba711d
kind: bug
title: bashy git apply refuses a rename inside a folder
seq: 5172
status: todo
priority: p2
labels:
    - git
created: 2026-12-24T07:15:23.987652Z
---

Confirmed 2026-12-23. A patch with 'rename from s/a' and 'rename to s/z' fails with 'a: No such file or directory' and changes nothing. Cause: git/apply.go strips one folder from rename lines, which have no a/ or b/ prefix. 'copy from/to' is refused as unrecognized input.
