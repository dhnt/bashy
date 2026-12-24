---
id: f315cffbd0fa
kind: bug
title: 'interp: a background job in a function with a value-less local drops the exported outer value'
seq: 5206
status: todo
priority: p3
labels:
    - sh
created: 2026-12-24T11:47:42.691988Z
---

export V=1; g(){ local V; sh -c 'echo ${V-gone}' & wait; }; g prints 1 in Bash 5.3 and 'gone' here. The same call in the foreground prints 1 in both. Seen while comparing story 0d38953dfe57 with Bash 5.3.20. Cause not looked at yet; likely the scopes are flattened for the background job. No older value reaches a program through this.
