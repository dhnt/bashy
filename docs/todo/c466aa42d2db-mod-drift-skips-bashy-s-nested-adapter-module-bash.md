---
id: c466aa42d2db
kind: bug
title: mod drift skips bashy's nested adapter module (bashy/yoke/go.mod)
seq: 4796
status: todo
priority: p2
labels:
    - bashy
created: 2026-12-18T14:30:18.106174Z
---

12-18: after yoke moved its managed agy pin to 1.6.0 and bashy's root go.mod followed, bashy mod drift reported 0 stale, yet bashy chat still launched agy 1.5.13: the yoke adapters (chat among them) build from bashy/yoke/go.mod, which still pinned the previous yoke. Fixed by hand in bashy c11dfd35. Expected: mod drift (and mod sync) cover every nested go.mod that builds a shipped adapter, so a pin bump cannot leave the adapters behind. Found while running the on-call elf one prompt with agy on the gate host.
