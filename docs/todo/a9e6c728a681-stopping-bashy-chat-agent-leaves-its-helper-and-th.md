---
id: a9e6c728a681
kind: task
title: Stopping 'bashy chat --agent' leaves its helper and the agent running
seq: 1798146363
status: todo
created: 2026-12-30T19:48:54.400062Z
---

Seen 2026-12-30: kill -TERM on the front process of 'bashy chat --agent codex-... --yolo' ended only that process; the chat helper (cache adapters/yoke/chat) and 'codex exec' went on without a parent and worked in the same folder as the restarted session. Expected: TERM and INT reach the helper and the agent, as with a closed terminal. Test: start with a stand-in agent, TERM the front, nothing left after 5 seconds.
