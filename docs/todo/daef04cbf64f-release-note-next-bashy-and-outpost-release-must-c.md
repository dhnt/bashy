---
id: daef04cbf64f
kind: task
title: 'Release note: next bashy and outpost release must carry the git path fix'
seq: 5171
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T07:15:22.015778Z
---

The next bashy release and the next outpost release both need the yoke pin with "git: refuse unsafe paths before writing" (story 676ed25e7a5b). Outpost calls the same library checkout, so its pin must move too. Check both pins before tagging. The release notes ask people to update. The owner decides when to release.
