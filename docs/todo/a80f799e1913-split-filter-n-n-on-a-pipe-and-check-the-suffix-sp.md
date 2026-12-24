---
id: a80f799e1913
kind: bug
title: 'split: --filter, -n N on a pipe, and check the suffix space before writing'
seq: 5142
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T01:00:56.337751Z
---

Left over from a7d3c91e5b20 (coreutils 15a54756), compared with GNU split 9.4:

- `--filter=COMMAND` is refused. GNU runs the command once per output file, with FILE set to the name and the chunk on standard input. The command must run in the bashy shell, not a host shell.
- `-n N` and `-n l/N` on a pipe such as `<(cmd)` are refused with "cannot determine file size". GNU 9.4 copies the pipe to a temporary file first. An endless device must stay refused.
- `-a 2 -n r/700` fails as GNU does, but leaves 676 files behind; GNU fails before it writes any.

Done when each has a test with the GNU result.
