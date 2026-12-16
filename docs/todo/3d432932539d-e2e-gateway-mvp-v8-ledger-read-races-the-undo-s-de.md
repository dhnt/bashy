---
id: 3d432932539d
kind: task
title: 'e2e gateway-mvp V8: ledger read races the undo''s decision record'
seq: 4660
status: ready
priority: p2
created: 2026-12-16T07:24:17.248823Z
prepared_by: claude-fable5.2
prepared: 2026-12-16T12:31:56.467509Z
prepared_digest: sha256:32b439cca6f8af9609959bf9e23783ab3ef0bc9d3faf851caea386f7936abb9c
---

A fleet e2e check of the shape ledger ("one shape ledger attempt attributes the undone wish to its member and vendors") failed once in Sprint 899 (gate host, 2026-12-16) and passes on re-read. CLASS: test defect (timing), not a product defect in what the train deploys.

Cause, in public code: yoke 7902bfe5 pkg/shape/program_runtime.go restoreHost calls activateProgram (the restored revision becomes visible) and only then writeDecision(undo) (the ledger record). A reader that waits for the revision switch and then reads 'bashy shape ledger' at once can land between the two. Re-read afterwards on a copy of the run's host state, the ledger shows exactly the expected attempt (one attempt, principal the contractor, standing undone, clients [muse, duet]). The order is unchanged since 12-01.

FIX FORWARD after the deploy: the hosted e2e harness (private repo) waits until the ledger shows the attempt as undone before asserting its fields. Optional product follow-up in yoke: write the undo decision before, or atomically with, the activation so a reader never sees the switch without the record.
