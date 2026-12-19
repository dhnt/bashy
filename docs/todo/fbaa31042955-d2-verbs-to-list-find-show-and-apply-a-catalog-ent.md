---
id: fbaa31042955
kind: feature
title: 'D2: verbs to list, find, show and apply a catalog entry; the button offers a match'
seq: 4005
status: todo
priority: p2
labels:
    - shapeware
    - catalog
    - yoke
    - extension
created: 2026-12-10T17:50:54.317379Z
---

Behaviour: CLI first with --json (MCP comes with it): list, find by site or category, show an entry, apply it as the person's own site shape (a copy they own and can change or remove, same semantics as adopt in Sprint 829 B7). On a site with a matching entry the extension-carried button says an example exists and applies it on the person's click; nothing is applied without that click. bashy shape state --url reports that a shape came from the catalog. Errors name the cause and the next command. Verification: verb tests; e2e on a fixture site: match offered, applied, removed. Depends on D1 and Sprint 829 B2, B3.

Spec: docs/plan-shapeware-facets-surfaces-runtime.md (Sprint D)
