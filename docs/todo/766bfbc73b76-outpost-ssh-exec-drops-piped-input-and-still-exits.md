---
id: 766bfbc73b76
kind: bug
title: outpost ssh exec drops piped input and still exits 0
seq: 1798146083
status: done
priority: p1
created: 2026-12-26T04:12:54.854275Z
assignee: pool-kjfsijgwvmotofsu
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-26T19:24:16.135399Z
closed_by: pool-kjfsijgwvmotofsu
---

Seen 2026-12-25 on rc.61, Mac to Mac: 'echo hi | bashy outpost ssh exec HOST -- cat' prints nothing and exits 0. A script piped to 'python3 -' never ran and nothing said so. Expected: input is forwarded like ssh, or a clear error. Root cause not investigated.

**Root cause (2026-12-26).** The server side already takes input (`stdin_b64`); the command `outpost ssh exec` never read or sent it. Fix: read a pipe or file to its end and send it, `-n` for no input as in ssh, over 16 MiB refused before anything runs. Checked live, Mac to Mac: pipe, piped script, 3 MB file by checksum, null input, `-n`, too large. Existing callers that loop over their own input need `-n`, as with ssh.

**Ready to merge (2026-12-26).** Outpost branch `s990-exec-stdin` at `7e5dcbb3`. The part up to `184feb2f` is reviewed and approved; the last commit is new and needs a short review. Input over a socket now gives a notice that says how to send it. It is not an error, because a program may hold a socket open without sending anything, and plain commands from it must keep working. Independent of Sprint 986: its outpost branch changes `cmd/outpost/main.go`, `go.mod`, `go.sum` and `internal/agent/requestwait`, and this one only `cmd/outpost/ssh_tree.go` and two test files.

**Merged (2026-12-26).** Outpost main `7e5dcbb3`, a fast-forward, approved by agy. Build and all `cmd/outpost` tests passed. The pins that carry it to bashy and the umbrella move with Sprint 986.
