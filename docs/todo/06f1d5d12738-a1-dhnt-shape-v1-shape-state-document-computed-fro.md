---
id: 06f1d5d12738
kind: feature
title: 'A1: dhnt.shape/v1 shape-state document computed from facet, scopes and genie config'
seq: 3985
status: todo
priority: p2
labels:
    - shapeware
    - yoke
created: 2026-12-10T17:41:28.066457Z
---

Problem: the button and agents have no single answer to 'can this caller shape this page, and how' (plan R2). Behaviour: one Go type and function in yoke/pkg/webconsole compute state (live, request, personal, disabled, unavailable), reason {code, fix}, you {facet, surface, can}, root and operations from requestFacet, AdmitsScope and genieConfigOf. No new permission; submit-time enforcement is unchanged. Verification: table test over owner, member with and without shape scope, account, visitor, anonymous, protected page and preview.

Spec: docs/plan-shapeware-facets-surfaces-runtime.md
