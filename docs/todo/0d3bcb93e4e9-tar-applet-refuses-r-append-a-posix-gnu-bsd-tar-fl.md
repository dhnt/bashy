---
id: 0d3bcb93e4e9
kind: bug
title: tar applet refuses -r (append), a POSIX/GNU/BSD tar flag the harness kit uses locally
seq: 4982
status: todo
priority: p0
labels:
    - coreutils
created: 2026-12-21T14:55:19.123391Z
---

Found 2026-12-21 by claude-2de4b155 (Sprint 385) in the applet-parity audit of the POSIX harness kit's local scripts.
What the kit writes (standalone/do-transfer.sh:73, runs on the launching machine): COPYFILE_DISABLE=1 tar -rf "$base_tar" -C "$work" .vsc-phase-gate
Expected: append the member to an existing uncompressed archive (POSIX pax/ustar -r, GNU and BSD tar -r).
Got: "tar: unknown shorthand flag: 'r' in -rf", exit 2. Repro: tar -cf a.tar d && tar -rf a.tar f  (under bashy).
Blocks the targeted POSIX run s385t5 on the bashy launcher (the transfer tarball cannot be built). Fix with a test against documented -r behaviour (append after the last member, end-of-archive blocks rewritten). Not as small as find -quit: supervisor to schedule.

## Root cause verified

The optional tar command imports Yoke's cmds/tar. Its mode flags only implement create, list and extract. Neither the long-option table nor old-style bundles recognize append, and the creation path truncates an existing archive. The harness invocation therefore fails during parsing before any member is written.
