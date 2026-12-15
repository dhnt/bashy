---
id: a8c82ca3edc4
kind: bug
title: Windows worker prerequisite missing on the observed outpost
seq: 4571
status: todo
labels:
    - remote-worker
reporter: instance/5804e751-b7b5-4b9a-8da8-ba15ace628e5
created: 2026-12-15T20:33:40.452528Z
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
parent: 9e0ad5cda6b6
depth: 1
---

S896.2 finding from 9e0ad5cda6b6.

Existing read-only observation recorded on S896.2 on 2026-12-15 found no executable for any of the five vendor tools in the native shell or Linux subsystem. Native gh was signed out and the subsystem lacked gh. A catalog binding alone cannot launch a tool. See yoke a0bc7f20 pkg/resources/circle_worker.go:32–39,83–93 for executable resolution after eligibility. This is evidence for that installation only. No fresh probe or sign-in was attempted. Installing a tool would leave the independent OS policy and dedicated credential requirements in place.
