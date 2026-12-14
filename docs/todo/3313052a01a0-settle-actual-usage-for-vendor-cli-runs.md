---
id: 3313052a01a0
kind: enhancement
title: Settle actual usage for vendor CLI runs
seq: 4418
status: todo
priority: p3
labels:
    - fleet
created: 2026-12-14T17:41:37.828902Z
---

Backlog from docs/design-fleet-dispatch.md (Sprint 870 design). Not part of Sprint 870.
Admission (beginWeaveAdmission, yoke/pkg/weave/weave_resource_admission.go) reserves a vendor CLI run with unknown tokens and never settles what it used. Read usage from the vendor's own telemetry or the quota delta across the run, and settle it, so accepted work per quota-% is measured per run.
