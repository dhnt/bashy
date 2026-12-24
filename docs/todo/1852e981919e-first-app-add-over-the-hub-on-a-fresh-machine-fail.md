---
id: 1852e981919e
kind: bug
title: First app add over the hub on a fresh machine fails once after 25 s while toolbox sets itself up
seq: 5251
status: todo
priority: p1
labels:
    - app
reporter: claude-44adbcd5
created: 2026-12-24T20:42:37.526343Z
---

Measured 2026-12-24 (Linux, 4 CPUs, network, fresh home): call 1 fails at the hub's 25 s limit for a live call, setup continues in the background, call 2 reaches the approval after 18 s; apps_host_list the same (25 s, then 16 s). Wanted: set toolbox up at install or right after pairing, or answer at once with 'setting up, try again in a minute'. Same family as the first genie delegate on a fresh install.

The text shown after the 25 s is wrong as well: "your machine did not answer (it may be offline ...)", while it is online and setting up. Say that it is being set up and to try again in a minute, or keep the call in the queue.
