---
id: 06f6232fbde7
kind: bug
title: 'bashy tar refuses -T FILE (read the names to archive from a file): a documented flag of both GNU tar and bsdtar'
seq: 4932
status: done
priority: p0
created: 2026-12-20T11:36:41.431537Z
assignee: claude-opus5.5
sprint: 947
sprint_id: e6a39621-5526-532e-9003-7bb2092f9921
sprint_title: 'First work on the new dev machine: secrets, four open defects and decisions, and the saved kb'
closed: 2026-12-21T10:41:36.77672Z
closed_by: claude-opus5.5
---

Seen 2026-12-20 on the dev box: tar -czf OUT -T list.txt printed 'tar: -T is recorded as a missing flag' and wrote nothing. Expected per tar(1): archive the paths listed one per line in FILE. Task: packing a list of evidence files. Worked around with the system tar.

## Root cause, 2026-12-21

Still refused on bashy dev (7a203eb): `bashy tar -czf out.tgz -T list.txt` exits 2 and writes nothing. `yoke/cmds/tar/tar.go` never declares `-T`/`--files-from`: it is not in the pflag set, in `tarLongOptions`, in the old-style letters of `expandOldStyle`, or in `orderedCreateOperands`. So `flagwish` records it as a missing flag.

Fix: `-T FILE` / `--files-from=FILE` (and old-style `T`) read names one per line from FILE, with `-` meaning stdin and the path relative to the invocation directory. Empty lines are skipped. The names stand where `-T` stands, so an earlier `--exclude` applies to them in order, as with operands. With `-c` they are files to archive; with `-t`/`-x` they are members. GNU tar also reads option lines (`-C DIR`) inside the file; such a line is refused with an error naming it, never silently taken as a file name. Test: create from a list file and from stdin, list and extract by a list, exclusion order, old-style `cTf`, the option-line refusal, and an empty list refused like an empty archive.
