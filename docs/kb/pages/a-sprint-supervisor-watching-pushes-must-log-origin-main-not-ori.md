---
id: 01a29093-e343-7b90-a1ea-6c9fed612d63
seq: 44
form: page
type: lesson
title: A sprint supervisor watching pushes must log origin/main, not origin/HEAD
description: 'WHEN a supervisor watches for a manager''s pushes while blocked on sprint wait: git log origin/HEAD can sit on a stale local symref in a shared checkout and show no movement for half an hour while origin/main moved (Sprint 938, 2026-12-19, four story commits missed for 33 minutes). Fetch and log the explicit branch (origin/main) or ls-remote the branch ref every few minutes alongside the wait; the wait reports submissions and handback, never pushes.'
status: candidate
source:
    tool: muse-690af3f9
created: "2026-12-19T23:12:20Z"
---
