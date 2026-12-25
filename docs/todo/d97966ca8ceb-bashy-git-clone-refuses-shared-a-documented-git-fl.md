---
id: d97966ca8ceb
kind: bug
title: bashy git clone refuses --shared, a documented git flag
seq: 5213
status: todo
priority: p2
labels:
    - git
reporter: claude-44adbcd5
created: 2026-12-24T18:13:40.605524Z
---

Seen 2026-12-24: bashy git clone -q --shared --no-checkout SRC DIR answers unknown flag. --shared (-s) is documented upstream. Fix after rc.60 is out: accept it, with one test per flag against real git (also look at --reference, --local and --no-hardlinks). Until then --external=true or the host git works.
