---
id: 985817fd3f26
kind: task
title: 'Alias principal: wire contract and client for self-joined members'
seq: 4108
status: todo
priority: p1
created: 2026-12-11T19:15:40.41811Z
sprint: 886
sprint_id: b34f1d9f-50e4-5e02-9d47-405753d923e0
sprint_title: 'Members'' directory, first slice: find a person or an app by need'
---

R10 items 1-2. Public wire contract (docs/) for self-join to a published app, the per-owner pairwise alias principal, per-owner email-by-consent (revocable), the notice relay to an alias, and alias in audience grants. yoke client and bashy verbs (--json). Acceptance against a fake hub: a self-joined member shows the owner only a display name and alias; two owners see different aliases for one member; consent reveals email to one owner only; a notice to an alias reaches the member's inbox; invited members unchanged (email). Hub side is a separate hosted-plane story. Spec: docs/plan-shapeware-facets-surfaces-runtime.md R10.

Amended 2026-12-11 (owner review): the contract and the consent prompt state that revoking consent stops future disclosure but cannot take an email back from an owner who already has it.
