---
id: eeb86b95b8f3
kind: bug
title: Update an unchanged Today page automatically during installation
seq: 1798146002
status: todo
priority: p1
labels:
    - release
created: 2026-12-24T22:54:26.22519Z
---

On macOS an ordinary upgrade from rc.59 to rc.60-dev kept the old Today base and served the same page until bashy bashy-defaults apply. Refresh unchanged defaults as part of the update. Verify the new links and counts appear without another command. Also verify a customized Today keeps its active revision and content, and a second update is idempotent.
