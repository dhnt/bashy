---
id: feebbb1b923d
kind: bug
title: 'zcode''s process leaks memory: 34 GB after 68 minutes, about 0.9 GB a minute while working'
seq: 5136
status: todo
priority: p1
labels:
    - yoke
created: 2026-12-23T23:43:16.709709Z
---

Seen 2026-12-23 on the dev box (macOS arm64, 36 GB) with the managed ZCode 4.0.0 started by bashy zcode. One node process (the CLI itself, no children counted) had a physical footprint of 34.1 GB, and 34.5 GB 27 seconds later. vmmap: 262187 VM_ALLOCATE regions of 128 KB each hold about 32 GB; nearly all of it is compressed, so it is written once and not read again. ps shows only 1.8 GB resident, so a limit that sums RSS does not see it. Allocator not identified yet (candidates: the terminal UI's native library or the JS heap). To do: 1) name the allocator, and whether an idle session grows too; 2) check upstream for a fix and move the managed version if there is one; 3) bashy chat sets no memory limit for an interactive session: warn the person and the agent when a session's footprint passes a limit, using the footprint and not RSS. Workaround: commit, record the state on the card, restart the session.

Cause proven: ZCode made a native SyntaxStyle on every Markdown render and never freed it (128 KiB arena pages). Fix yoke bdbd2e09, branch fix/zcode-native-memory, reviewed, waiting for merge: 10,000 calls grow the footprint 166 MB before, 0.1 MB after. Open: a long real session, a smaller setText growth, and a warning when a session's footprint gets large.
