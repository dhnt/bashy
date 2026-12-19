---
id: 06f1d5d12738
kind: feature
title: 'A1 (MVP): shape-state document: live, request or unavailable for the caller'
seq: 3985
status: todo
priority: p2
labels:
    - shapeware
    - yoke
created: 2026-12-10T17:41:28.066457Z
sprint: 940
sprint_id: 01acdde2-7654-5573-8842-40fbf90c232a
sprint_title: 'Shapeware A/O/C: shape state for owner, member and visitor (CLI + button)'
---

Problem: a member (A) or visitor learns what their wish does only at submit; agents have no answer to 'can this caller shape this app, and how' (plan R2).
MVP behaviour: one Go type and function in yoke/pkg/webconsole return {state, reason{code, fix}, you{facet}} from the existing requestFacet and AdmitsScope. States: live (owner, or anyone whose wish activates on the owner's line), request (member whose wish becomes a candidate for the owner to approve), unavailable (visitor, anonymous, member without scope; reason.fix names the next command or who to ask). No new permission; submit-time enforcement unchanged.
Out of MVP (backlog): personal, disabled/sub-app root, surface, operations list.
Verification: table test over owner, member with and without shape scope, visitor, anonymous, and one person holding every role (sees live).

Spec: docs/plan-shapeware-facets-surfaces-runtime.md (R2/R3), MVP cut 2026-12-19 for A/O/C, Sprint 940.
