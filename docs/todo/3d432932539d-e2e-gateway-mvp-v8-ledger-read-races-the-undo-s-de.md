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

CORRECTION (2026-12-24, Sprint 973, repeat of the same single failure): the cause above is wrong for this check. The complete ledger was rebuilt from the run's saved log with the frozen code: one attempt, right candidate, principal, clients [muse, duet], standing undone, by person. The only field that differs is `line`: the check expects the owner's account, the record says the host owner's line `os:<OS user>`. That is the intended rule since bashy 5ec8b72fb and 38f423ec2 (2026-12-10): an app with no bound owner that the console serves is shaped on webconsole.HostOwnerPrincipal, so the console shows the result. The check is older than the rule. CLASS: test defect (stale expectation), not timing. Fix: expect exactly the host owner's line, here and in the later checks of the same scenario. The write order in restoreHost stays a possible, unproven follow-up.
