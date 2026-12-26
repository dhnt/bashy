---
id: 766bfbc73b76
kind: bug
title: outpost ssh exec drops piped input and still exits 0
seq: 1798146083
status: todo
priority: p1
created: 2026-12-26T04:12:54.854275Z
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
---

Seen 2026-12-25 on rc.61, Mac to Mac: 'echo hi | bashy outpost ssh exec HOST -- cat' prints nothing and exits 0. A script piped to 'python3 -' never ran and nothing said so. Expected: input is forwarded like ssh, or a clear error. Root cause not investigated.

**Root cause (2026-12-26).** The server side already takes input (`stdin_b64`); the command `outpost ssh exec` never read or sent it. Fix: read a pipe or file to its end and send it, `-n` for no input as in ssh, over 16 MiB refused before anything runs. Checked live, Mac to Mac: pipe, piped script, 3 MB file by checksum, null input, `-n`, too large. Existing callers that loop over their own input need `-n`, as with ssh.

**Before merging.** The fix is outpost branch `s990-exec-stdin` at `184feb2f`, reviewed and approved, to merge after Sprint 986 lands. Input that arrives over a socket (some programs, Node-based ones included, start commands that way) is still ignored in silence: first make that case an error that names the fix (use a pipe or a file, or `-n`), with a test.
