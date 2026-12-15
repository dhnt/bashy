---
id: 548d36da6cab
kind: test
title: 'S896.3: on our own outposts: real sprint stories worked from managers on the dev box by workers on the owner''s other outposts (Linux host first, then Windows); per story where it ran, hand steps, dev box load'
seq: 4559
status: todo
priority: p1
labels:
    - remote-worker
reporter: owner
created: 2026-12-15T20:12:41.342611Z
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
---

Owner, 2026-12-15: dhnt bashy is itself a startup with one owner and several outposts; test the remote agents there, for real. Spec: docs/plan-remote-agent-worker.md, 'We are the first startup to test it on' and story S3. Each serving outpost's steward or owner rule approves the lease. Where the current machinery refuses a host (the design text says only Codex on macOS serves today), that refusal is the finding: file it with evidence against this sprint. Hosts are named by role only in anything committed. Never containers on the dev box.
