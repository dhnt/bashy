---
id: 57959aa096e0
kind: bug
title: A sprint's story root is registered to one local clone, so the board follows that clone, not the owner
seq: 5040
status: todo
priority: p2
labels:
    - supervision
created: 2026-12-22T10:59:42.599848Z
---

Remote supervision retrospective (Sprint 956 story 1), taken from the codex board-repair report: Sprint 955's only registered story root is one local umbrella clone on the dev machine; it was kept only for that reason. Wanted: a story root that resolves from the owner's registered checkouts (or the committed store), so a clone can be removed and a supervisor on another outpost sees the same board.
