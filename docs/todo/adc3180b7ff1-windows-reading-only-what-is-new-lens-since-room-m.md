---
id: adc3180b7ff1
kind: bug
title: 'Windows: reading only what is new (lens --since, room messages for the contact book) always says the position expired'
seq: 1798146302
status: todo
priority: p1
labels:
    - windows
created: 2026-12-30T04:05:37.378996Z
---

Seen in the Windows tests of rc.64-dev (2026-12-29): yoke/pkg/room TestReadDeltaAppendRestartRotation, yoke/pkg/contacts TestContactBook, yoke/cmds/lens (6 --since tests), yoke/pkg/lens/provider. The first read already answers "room delta cursor expired", "delta position expired" or "file identity unavailable on this filesystem".
Cause (read in the code): deltaInode in yoke pkg/room/delta.go and the same in cmds/lens/since.go and pkg/lens/provider/run_history.go take the field Ino of os.FileInfo.Sys(). Windows has no such field, so the number is 0 and every read is refused.
For a person: `bashy lens --since` never works on Windows; a reader must start from the beginning each time.
Wanted: one helper that gives a file's identity on every system (Windows: volume serial and file index from GetFileInformationByHandle on the open file), used in these three places. The tests above are the check.
