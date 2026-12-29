---
id: f1045b2ef473
kind: bug
title: sprint handoff --reviewer cannot replace a reviewer whose session has ended
seq: 1798146232
status: todo
priority: p2
created: 2026-12-29T08:24:11.360613Z
---

Seen on Sprint 980, 2026-12-29: sprint handoff --reviewer SEAT was refused with 'reviewer already set to' a session that had ended, and the error names no fix. Expected: allow the change when the old reviewer's session is gone, or by the owner, recorded on the card. Code: yoke pkg/weave/weave_story.go, the reviewer check in handoff.
