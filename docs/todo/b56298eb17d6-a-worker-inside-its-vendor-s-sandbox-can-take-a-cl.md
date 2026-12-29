---
id: b56298eb17d6
kind: bug
title: A worker inside its vendor's sandbox can take a claim
seq: 1798146157
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T12:40:24.484982Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T13:08:27.447616Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T15:31:26.246445Z
---

A worker started with bashy delegate --sandbox workspace-write cannot use bashy claim: "unattributed agent session: an agent id is required ... launch a roster member through the dispatcher", although it was. Cause: room.PidAlive (yoke pkg/room/pidalive_unix.go) reads EPERM from signal 0 as dead; inside a sandbox every process outside answers EPERM, so all launch records look stale. pkg/weave has the same test.
Done when: EPERM counts as alive in both; a test with sandbox-exec fails without the fix; a live sandboxed worker takes a claim; a live claim held outside still blocks one made inside; another vendor reviews it.
