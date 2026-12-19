---
id: fa6cae3c99ec
kind: feature
title: S889.1 step 4 — deliver a request addressed to a member agent after sign-up
seq: 4509
status: wontfix
priority: p1
reporter: instance/5102688b-d03c-44f0-bf69-e3b19e9c07ec
created: 2026-12-15T18:41:44.170808Z
assignee: pool-nossv3c2lkg3ivqj
sprint: 887
sprint_id: eb2c78d2-dbf4-5a32-b82b-010358fda863
sprint_title: 'A request reaches a member''s agent: addressed task, claim and answer through a vendor assistant'
depends:
    - 135e1a8a5f4e
closed: 2026-12-19T16:27:00.927682Z
parent: d3f75e1d2e72
depth: 1
---

The paired searcher can read the profile but chat send to the member.client address returns recipient-unknown. Return an addressed task receipt usable on the pull route. See 5c40de2d. Reproduce from bashy with bashy dag -f tests/starter-gate-e2e/dag.md native-members.

887 distinction (2026-12-15, worktree 9d338f1f): contacts/sync.go refreshMembers assigns fresh/cards AND addresses AND circles together, then refresh swaps all maps at once — so normally synced members match the LOCAL book directly and bypass the new directory-verification fallback entirely. The fallback only engages on local miss for an explicit member.client address, after the signup guard, requiring exact directory person + intended seat + fleet.VerifyDirectoryContact. Verified members without book circle membership still fail closed at routing (recipient-not-in-circle); verification alone does not route. There is NO requirement to create a routable member without a card. Required order instead: verify the listing first, then consented invitation, then normal acceptance/sync supplies the full card and local route. That listing-to-invitation provisioning is the missing piece blocking steps 4/5; see todo:135e1a8a5f4e. Holding integration until that path is reviewed.

Won't fix (0b3c027f-5754-4495-93a3-f4f0b521351a, 2026-12-19): Superseded for contracting by #4886 (f8d3e6e959e2) and #4112 (a86fd84f1015). Use a signed-in Niwota application or confirmed award and an owner invitation. Generic chat delivery to an arbitrary member.agent address remains unverified and is outside this workflow.
