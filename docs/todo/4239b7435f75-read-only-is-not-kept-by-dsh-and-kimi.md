---
id: 4239b7435f75
kind: bug
title: Read-only is not kept by dsh and kimi
seq: 1798146248
status: done
priority: p0
labels:
    - security
created: 2026-12-29T11:24:26.104243Z
closed: 2026-12-29T15:14:31.77383Z
---

bashy chat --read-only and --no-yolo take the kill-switch flags off the command line. dsh gets its full access from the environment instead (tools/dsh.yaml sets DSH_PERMISSION_MODE=danger-full-access on every launch), so nothing is taken away. kimi -p (2.1.1) runs a prompt without asking, and nothing names a read-only mode; kimi --plan exists, whether it goes with -p is not checked. Found 2026-12-29 while fixing the same gap for zcode (its one-shot default is yolo; fixed in Sprint 998, story 78ed4c3215f1, together with a live proof that a write is refused). Wanted: a read-only launch of each tool cannot write, one test per tool that tries it, and a tool that has no such mode is refused with a clear message.
