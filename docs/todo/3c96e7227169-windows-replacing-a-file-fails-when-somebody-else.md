---
id: 3c96e7227169
kind: bug
title: 'Windows: replacing a file fails when somebody else has it open for a moment (git clone, message files, memory)'
seq: 1798146301
status: todo
priority: p1
labels:
    - windows
created: 2026-12-30T04:05:36.951133Z
---

Seen in the Windows tests of rc.64-dev (2026-12-29), all "Access is denied" from os.Rename onto an existing or just written file:
- yoke/pkg/src: 3 tests. bashy's git renames .git/config.lock to .git/config in a new clone (2), and an imported app folder is moved into place (1). So `bashy src fetch` or `bashy git clone` can fail now and then on Windows.
- yoke/pkg/bus TestWriteFileAtomicConcurrent: two writers of one file.
- ycode/pkg/memex/memory TestManager_ConcurrentSave: 12 times.
Cause: Windows refuses the rename while another program or an own reader (virus scanner, indexer, second bashy) has the file open. The code tries once. Nothing is lost: the old file stays, the command fails.
Wanted: one shared helper that repeats the rename for a short time (about 2 seconds) on ERROR_ACCESS_DENIED and ERROR_SHARING_VIOLATION, Windows only, as Go's own cmd/internal/robustio does; used by the git lock files, the atomic writers of yoke and ycode, and the folder move of yoke/pkg/src. A last failure still reports the real error. Test: hold the file open for 300 ms in another handle.
Same family: 7e88ee629be3, 126a976de4d4.
