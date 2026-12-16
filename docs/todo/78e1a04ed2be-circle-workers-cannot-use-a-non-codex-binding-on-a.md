---
id: 78e1a04ed2be
kind: bug
title: Circle workers cannot use a non-Codex binding on a supported host
seq: 4567
status: assigned
priority: p1
labels:
    - remote-worker
reporter: instance/5804e751-b7b5-4b9a-8da8-ba15ace628e5
created: 2026-12-15T20:33:37.917655Z
assignee: pool-5fpm4wdenammxhgf
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
parent: 9e0ad5cda6b6
depth: 1
---

S896.2 finding from 9e0ad5cda6b6.

Yoke a0bc7f20 pkg/resources/circle_worker.go:27–30 and 127–130 require the exact tool codex at both offer and launch. The production pool filters offers in pkg/weave/circle_host.go:75–90. Enabling another tool locally cannot make it eligible to serve a circle worker. The fixture tool at pkg/weave/circle_e2e_test.go:82 does not exercise this backend.

On Darwin TestS896Binding admitted codex and refused claude, muse, agy and opencode at eligibility. TestCircleRejectsUnknownBinding passed (pkg/resources/circle_worker_darwin_test.go:119–123). No actual worker ran. See parent 9e0ad5cda6b6 for the offline probe source and log.
