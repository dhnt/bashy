---
id: aa9c3c050e67
kind: bug
title: 'Windows: mv of a folder onto an empty folder of the same name is refused'
seq: 1798146040
status: todo
priority: p2
labels:
    - coreutils
    - windows
reporter: claude-opus5.6
created: 2026-12-25T06:31:34.514817Z
---

Seen 2026-12-24 on the Windows host, the same in rc.58: `mv q/a d` with an empty `d/a` says "Permission denied", exit 1; GNU mv replaces the empty folder. Nothing is lost.
Cause: cmds/mv/rename_other.go uses os.Rename, and Windows does not rename onto an existing folder. Test: TestMvStillReplaces/empty_directories is red there.
Done when: an empty target folder is removed first (never a filled one) and that test is green on Windows.
