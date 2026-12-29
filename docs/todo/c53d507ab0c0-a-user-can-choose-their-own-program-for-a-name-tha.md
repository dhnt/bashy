---
id: c53d507ab0c0
kind: feature
title: A user can choose their own program for a name that bashy ships, git first
seq: 1798146179
status: todo
priority: p2
created: 2026-12-27T18:41:05.44279Z
---

Today a registered command may shadow a program on PATH, never a command bashy ships; system git is possible per call with --external only. Wanted: one general, explicit user setting that puts a program of the user in place of a shipped name, with git as the first use. Off by default, visible (which program answers, and why), never switched silently, easy to undo. A script limited by '# Writes only:' cannot be held to its limit through a foreign program: it refuses or says so. Bashy gives the mechanism, the user makes the choice. Design first.

## Goals the owner added, 29 Dec 2026 (for the plan after rc.64; nothing is built yet)

- "I would suggest make the builtin/non replaceable tools as little as possible. i.e bashy becomes a \"shell\" that has builtin posix required tools plus a few rod (for managing additions tools)"
- "this way, any new addition of tools/features, bashy needs not be be tagged/built again"
