---
id: ca1b694ea041
kind: bug
title: Two distinct outposts sharing one profile cannot form a circle lease link
seq: 4569
status: todo
labels:
    - remote-worker
reporter: instance/5804e751-b7b5-4b9a-8da8-ba15ace628e5
created: 2026-12-15T20:33:39.187637Z
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
parent: 9e0ad5cda6b6
depth: 1
---

S896.2 finding from 9e0ad5cda6b6.

Yoke a0bc7f20 pkg/weave/circle_wire.go:60–65 rejects Self equal to Peer independently of Host equal to PeerHost. Both sides call circleLinks before transport. Setup A is blocked when both outposts use the same profile. The comparison is on profile IDs. It does not prove a single owner with separate profiles is blocked. The fixture at circle_e2e_test.go:206–211 has distinct profiles and hosts.

TestS896Links kept two host IDs distinct, changed only Peer to equal Self and observed invalid pool link or reused key. The distinct-profile control passed. See parent 9e0ad5cda6b6 for the offline probe source and log.
