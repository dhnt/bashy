---
id: aaee4512bf4e
kind: bug
title: Circle handoff cannot require a serving OS or machine size
seq: 4570
status: todo
labels:
    - remote-worker
reporter: instance/5804e751-b7b5-4b9a-8da8-ba15ace628e5
created: 2026-12-15T20:33:39.843002Z
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
parent: 9e0ad5cda6b6
depth: 1
---

S896.2 finding from 9e0ad5cda6b6.

Yoke a0bc7f20 pkg/weave/weave_story.go:1648–1656 exposes circle and vendor. circle_client.go:59–95 tries matching links in file order, requests by band and vendor and returns after a successful lease. circle_host.go:102–113 filters by minimum band and prefers the vendor. Neither circle_wire.go:32–41 nor pkg/agentpool/offer.go:11–18 has a top-level OS or hardware requirement. Local capacity admission does not select a target OS or requested machine size for setup C.

TestS896Placement enumerated handoff flags, circleMessage and Offer fields. None of those top-level fields specifies target OS, CPU, memory or disk. The selector does not interpret nested terms as placement criteria. TestCircleSpare and TestCircleQuotaFloor covered capacity controls separately. See parent 9e0ad5cda6b6 for the offline probe source and log.
