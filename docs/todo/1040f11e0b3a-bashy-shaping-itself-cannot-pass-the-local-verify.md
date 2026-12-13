---
id: 1040f11e0b3a
kind: bug
title: 'bashy shaping itself cannot pass the local verify leg: src/bashy (and src/yoke) carry no shaping contract or checks, so shape verify says ''no required checks'' and the local merge needs a human waiver'
seq: 4303
status: todo
priority: p1
labels:
    - shaping
created: 2026-12-13T16:09:54.202315Z
---

Found 12-13 by S849 G4 real run on the dev box (06ef1a85c86b). A real codex wish on src/bashy (git tag --sort, todo c0cefe389ada) opened local PR 2, whose repo gate (.bashy/gate: bashy dag build) passed. shape verify src/bashy 2 then failed: 'no required checks: an unchecked candidate is unverified, not verified' (yoke pkg/shape/verify freezeChecks finds no checks/ and the repo has no contract.bsh). src.MergePR requires that sealed verify, or an approval record that only a human channel can write (approve src --approval; an agent cannot self-approve). So shape approve, and the fork promotion that needs a merged local PR, are unreachable for bashy's own repos. The fake-only e2e (TestSelfShapingE2E) passes because its fixture upstream ships a contract and checks. Fix options (decide one): commit a minimal contract.bsh + checks/ to qiangli/bashy and qiangli/yoke that run the repo's own gate inside the verifier's cap, or let VerifyPR grade a src PR by the repo gate the PR already recorded. Until then the self-shaping route needs a human waiver per change.
