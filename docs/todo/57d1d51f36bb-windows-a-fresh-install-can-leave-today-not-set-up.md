---
id: 57d1d51f36bb
kind: task
title: 'Windows: a fresh install can leave Today not set up when a virus scan holds the unpacked Go tools'
seq: 1798146376
status: todo
created: 2026-12-30T22:04:20.4999Z
---

Install check of rc.67-dev, 30 December 2026, Windows, fresh account, busy computer: 'Go toolchain unavailable: rename ...stage-N\go -> ...\1.27.5\go: Access is denied'. Today was not set up, its schedule not enabled; the installer said so and named the command to try again (bashy bashy-defaults apply). Cause: pkg/binmgr promoteTree renames each unpacked folder exactly once; on Windows a scanner or indexer may hold a new file for some seconds. The code is the same as in rc.66-dev, where the check passed. Wanted: try the rename again for a limited time on Windows (sharing violation and access denied only), test with a held file; the same for the three single-file renames next to it.
