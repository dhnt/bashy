---
id: b56298eb17d6
kind: bug
title: A worker inside its vendor's sandbox can take a claim
seq: 1798146157
status: submitted
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T12:40:24.484982Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T15:31:26.246445Z
---

A worker started with bashy delegate --sandbox workspace-write cannot use bashy claim: "unattributed agent session: an agent id is required ... launch a roster member through the dispatcher", although it was. Cause: room.PidAlive (yoke pkg/room/pidalive_unix.go) reads EPERM from signal 0 as dead; inside a sandbox every process outside answers EPERM, so all launch records look stale. pkg/weave has the same test.
Done when: EPERM counts as alive in both; a test with sandbox-exec fails without the fix; a live sandboxed worker takes a claim; a live claim held outside still blocks one made inside; another vendor reviews it.
