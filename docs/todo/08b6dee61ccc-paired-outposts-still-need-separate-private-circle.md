---
id: 08b6dee61ccc
kind: bug
title: Paired outposts still need separate private circle lease setup
seq: 4568
status: todo
labels:
    - remote-worker
reporter: instance/5804e751-b7b5-4b9a-8da8-ba15ace628e5
created: 2026-12-15T20:33:38.547025Z
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
parent: 9e0ad5cda6b6
depth: 1
---

S896.2 finding from 9e0ad5cda6b6.

In yoke a0bc7f20 pkg/weave/circle_client.go:54 and circle_host.go:272 both sides read circles.json. circle_wire.go:43–81 requires a private regular file and a distinct 32-byte pairing key. The production reader has no setup writer in the searched sources. The fixture writes both entries itself in circle_e2e_test.go:206–212. The serving side also requires sharing, membership, a published binding, a rule, a credential-free HTTPS origin and dedicated model and repository credentials (circle_host.go:49–79,117 and pkg/resources/circle_worker.go:127–139). Existing host pairing alone does not provide these. No secrets were inspected.

TestS896Links accepted a private file with a valid fixture pair and refused a missing file, a short key and a public file. TestS896Binding refused either missing dedicated credential independently. TestCircleLeaseRule passed (pkg/ask/circle_test.go:5–17). See parent 9e0ad5cda6b6 for the offline probe source and log.
