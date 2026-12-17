---
id: 5f959a8a94d4
kind: task
title: 'Ship the feedback host-store fix: bump consumers to yoke 29492384, update bashy on the dev box, turn feedback capture back on'
seq: 4765
status: todo
priority: p1
labels:
    - feedback
created: 2026-12-17T18:59:45.801895Z
---

yoke 29492384 (2026-12-17) files captured failures in the host store, never in the repository the command ran in; umbrella gitlink bumped. Not yet in any built bashy: the consumers (bashy, ycode and the others bashy mod drift lists) still pin yoke 2c5e929f. Until a bashy with the fix is installed, the old binary keeps writing docs/todo/fb-*.md into whichever checkout a command fails in, so capture was turned off on the dev box (bashy feedback off) on the owner's fix-or-disable instruction. Steps: bashy mod sync --only yoke with the bashy src pin record, build and unit tests on the build host, commit and push each consumer, bump umbrella pins; update bashy on the dev box; bashy feedback on; confirm a failing command inside a repository leaves git status clean. Existing tracked fb-*.md records in umbrella and bashy docs/todo are left as they are.
