---
id: ea30c153d4fa
kind: task
title: SIGTERM to bashy alone leaves the external tool it started running (bashy aws, gh and others); forward it without moving the tool to its own process group, which breaks terminal prompts and group kills
seq: 1798146089
status: done
created: 2026-12-26T13:21:47.895752Z
closed: 2026-12-27T04:56:47.741509Z
---

Back on Sprint 990 the same day: the owner asked its session to keep working on it. Work on branches; nothing into a main before the tag without the supervisor's yes.

## Merged, 2026-12-26

On public main after rc.63: yoke cd49d0a5, ycode 04854bf6, outpost 5bbe4bb2, bashy c592cf69. The full agentos suite, command and release-tool tests pass on the Linux gate host; all six release targets are within their new size limits (about 17 MB smaller each). Goes out with the next release.
