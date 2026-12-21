---
id: 378d873ffc21
kind: bug
title: 'bashy stat -c ''%A'' (permission string) is refused: ''format directive %A is not supported by pure-Go coreutils'''
seq: 4966
status: done
priority: p0
labels:
    - coreutils
reporter: claude-opus5.5
created: 2026-12-21T11:37:17.251954Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T12:01:29.673206Z
closed_by: claude-opus5.5
---

Seen 2026-12-21 on the new dev machine (installed bashy dev bc8b542), checking file modes after creating a key: 'stat -c "%A %n" FILE...' failed with 'stat: format directive %A is not supported by pure-Go coreutils'. GNU stat documents %A (access rights in human-readable form, e.g. -rw-------) alongside %a. Expected: the same output as GNU stat for %A, with a test against the documented format for a file, a directory and a symlink. Worked around with ls -l, which never replaces the fix (owner rule on refused documented flags).

## Root cause, 2026-12-21

coreutils `cmds/stat/stat.go`: the format check accepts only the directives in `supported = "%nsFaUGugxyzih"`, and `expandFormatStr` has no case for `A`. The value already exists: the default output prints the permission string from `m.modeStr` (`Access: (0644/-rw-r--r--)`). So `%A` was simply never wired into `-c`/`--format`. Fix: add `A` to the supported set and expand it to `m.modeStr`, the same string the default output shows. Test: `%A` for a 0600 file, a 0700 directory and a symlink (lstat, starts with `l`), equal to the default output's string. Then compare with GNU stat on the gate host's Linux lane.
