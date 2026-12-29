---
id: 696b58873757
kind: bug
title: 'Genie on a paid model: the vault lookup calls bashy secret get, which no longer exists'
seq: 1798146246
status: todo
priority: p2
labels:
    - secrets
created: 2026-12-29T10:50:00.584983Z
---

Found 2026-12-29 while proving ycode over ACP (Sprint 998, story 78ed4c3215f1).
What happens: bashy genie or bashy ycode acp with a model whose key is not bound in secrets.map prints "secret: unknown command get" twice and stops.
Cause: genieExternalKey (bashy internal/agentos/genie_external.go) runs `secret get REF`. The command was renamed to `show`, and `show` now answers only a person at a terminal, so step 3 of the lookup can never work. The error also tells an agent to use `bashy secret show`.
Expected: the key is resolved in process with the rules that hold for agents, or step 3 goes away; the error names the binding line as the fix. A test covers a ref that is only in the vault.
