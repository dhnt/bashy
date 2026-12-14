---
id: b53c7ce9d038
kind: task
title: 'PR lane has no config for the module repos (qiangli/bashy, qiangli/yoke): its default classes and gates target the dhnt/bashy superproject layout'
seq: 4301
status: done
priority: p1
labels:
    - shaping
created: 2026-12-13T15:35:10.535082Z
closed: 2026-12-14T04:32:14.35375Z
---

Found 12-13 by S849 G4 (06ef1a85c86b). yoke pkg/sdlc DefaultPRClasses gate dispatch/engine paths on script/bash53-gate.sh, tests/hosted-starters-e2e/run.sh and go test ./... of the superproject; a PR to qiangli/bashy or qiangli/yoke (what shape push --to fork opens for src/bashy and src/yoke) has neither those files nor a committed .bashy/sdlc.yaml, so a real tick has no usable class. Gap: commit a .bashy/sdlc.yaml per module repo (classes, gates per the repo's own .bashy/gate, sandbox image = the locked build image) and give the lane runner on the gate host a token with pull-request write and merge on those repos (resource question for the owner: which token, where it lives). The e2e TestSelfShapingE2E drives the lane with an explicit config, so the product code is proven; only the per-repo config and the credential are missing.
