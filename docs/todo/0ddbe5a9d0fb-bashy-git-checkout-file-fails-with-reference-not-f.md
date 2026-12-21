---
id: 0ddbe5a9d0fb
kind: bug
title: bashy git checkout -- FILE fails with 'reference not found' (legitimate upstream form)
seq: 4947
status: done
priority: p0
labels:
    - git
created: 2026-12-21T09:30:17.206482Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T10:25:58.418107Z
closed_by: claude-opus5.5
---

Agent ran: git checkout -- git/configcmd.go in a yoke checkout to discard a working-tree edit (git-checkout(1): 'git checkout [--] <pathspec>' restores the file from the index). bashy git answered 'checkout: reference not found' and left the file modified. Expected: the file restored from the index, exit 0. Found while doing todo 8a10e79f.

## Root cause (product defect)

Cobra consumes the separator and records its position in ArgsLenAtDash.
gitCheckoutCmd ignores that position and passes the sole argument as
CheckoutOptions.Branch. Yoke tries a branch and then a revision, so a
tracked filename fails reference lookup or can switch branches on a name
collision. The native argv handler also lacks a stage-zero index checkout.
The worktree-only restore must leave HEAD and the staged version intact.

The agent-identity judge was not run because this change only handles arguments for one git verb and leaves caller identity and dispatch unchanged.

## Delivery

Accepted after gate-host vet, the three focused tests and three green runs of the Yoke git package. Yoke 9a0fd9fc and Bashy e7760d45 preserve the reviewed code. The Bashy regression covers a filename that also names a branch. Standalone builds passed for Outpost 9fbdd299, Ycode ee3d40c3, Bashy and both nested modules. All 65 pins are in sync.
