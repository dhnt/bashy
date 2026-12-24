---
id: 39e4731072eb
kind: bug
title: 'yoke shape ledger: an incident seen with automation off rewrites the attempt''s author to the reporter'
seq: 5138
status: todo
priority: p2
labels:
    - yoke
reporter: zcode-glm-5.4
created: 2026-12-24T00:06:39.195323Z
---

Found by zcode-glm-5.4 on 2026-12-24 while tracing story d4c4681bba1f (yoke webconsole: three tests are red on every host) at yoke ac800ad8. It is NOT a cause of those failures; filed separately.

With unattended shaping off (the default since yoke 5662b92a), an incident observed on an activated revision rewrites that attempt's `principal` in the ledger to the reporter's. The ledger and the history then disagree about who made the change.

Evidence, from the red run of TestWebconsoleOutOfScopeWishQueuesOnOwnerAndCoOwnerDecides with no opt-in: member C's wish "member code change" is approved and activated; `/api/shape/site/history` reports its author as cloud:c@example.test; the owner's and the member's ledger show the same attempt with principal and line cloud:o@example.test (the owner, who reported the incident) and no trace of cloud:c@example.test.

Mechanism: `logTrigger` (pkg/webconsole/shaped_repair_limit.go) logs `refusal/off` for a first-seen incident when automation is off. `Fold` (pkg/shape/ledger.go) gives an `incident:` line to the problem of the attempt active at that revision; a `trigger` line opens a new attempt row, but a `refusal` line carries no candidate, so it lands on the problem's last attempt, and the generic field copy overwrites `Principal` because the refusal carries the reporter's.

Scope: any refusal line, so the behaviour predates 5662b92a; it was rare while automation defaulted to on and is now the common path. Member effect: ForViewer hides a principal that is not the viewer's, so a member no longer sees their own address on their own change once an incident is observed on it.

Class: product defect candidate, not confirmed by its owner. Reproduce: run that test with no `auto.on` in the fake home and read the ledger. Not changed by story d4c4681bba1f, which fixes tests only.
