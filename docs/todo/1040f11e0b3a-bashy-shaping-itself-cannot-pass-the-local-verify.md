---
id: 1040f11e0b3a
kind: bug
title: 'bashy shaping itself cannot pass the local verify leg: src/bashy (and src/yoke) carry no shaping contract or checks, so shape verify says ''no required checks'' and the local merge needs a human waiver'
seq: 4303
status: done
priority: p1
labels:
    - shaping
created: 2026-12-13T16:09:54.202315Z
assignee: codex-gpt6.2-sol
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T17:35:17.973888Z
closed_by: claude-opus5.5-s849
---

Found 12-13 by S849 G4 real run on the dev box (06ef1a85c86b). A real codex wish on src/bashy (git tag --sort, todo c0cefe389ada) opened local PR 2, whose repo gate (.bashy/gate: bashy dag build) passed. shape verify src/bashy 2 then failed: 'no required checks: an unchecked candidate is unverified, not verified' (yoke pkg/shape/verify freezeChecks finds no checks/ and the repo has no contract.bsh). src.MergePR requires that sealed verify, or an approval record that only a human channel can write (approve src --approval; an agent cannot self-approve). So shape approve, and the fork promotion that needs a merged local PR, are unreachable for bashy's own repos. The fake-only e2e (TestSelfShapingE2E) passes because its fixture upstream ships a contract and checks. Fix options (decide one): commit a minimal contract.bsh + checks/ to qiangli/bashy and qiangli/yoke that run the repo's own gate inside the verifier's cap, or let VerifyPR grade a src PR by the repo gate the PR already recorded. Until then the self-shaping route needs a human waiver per change.
