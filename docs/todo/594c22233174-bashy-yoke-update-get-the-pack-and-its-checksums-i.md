---
id: 594c22233174
kind: bug
title: 'bashy yoke update: get the pack and its checksums itself; the refusal does not say how to go on'
seq: 1798146310
status: todo
priority: p1
labels:
    - yoke
created: 2026-12-30T06:18:04.252465Z
sprint: 1004
sprint_id: 2573b450-7b7d-5bf3-892e-d3b35867f326
sprint_title: 'Yoke pack: new yoke features reach a computer without a new bashy'
---

Found 2026-12-29 with the published empty pack v0.1.0: 'bashy yoke update v0.1.0' on a computer without the cached checksum module ends with 'module lookup disabled by GOPROXY=off'. A person must first download the manifest into yoke/incoming/v0.1.0 and run 'go mod download github.com/dhnt/yoke-hashes@v0.1.0'. Do: the update fetches both itself (release yoke-pack/vX of the yoke repository, checksums through the public checksum database), checks as today, works offline when both are there, and an error names the next command. Contract first. For rc.66-dev; needed before the first pack with commands (S1004.2).
