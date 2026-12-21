---
id: ba8da11db157
kind: bug
title: Bootstrap pre-commit hook fails on macOS when env selects Bash 3.2 for the scrub gate
seq: 4958
status: done
priority: p1
labels:
    - hooks
    - onboarding
created: 2026-12-21T10:26:28.129435Z
closed: 2026-12-21T10:29:03.239673Z
---

After script/bootstrap.sh on macOS, a commit outside the Bashy shell invokes script/scrub-gate.sh via the generated pre-commit hook. Its env bash shebang resolves to system Bash 3.2, which lacks mapfile. The hook aborts at line 30 before checking staged files. When Bashy is installed, the hook should invoke Bashy explicitly to run the scrub gate. Verify a clean commit passes and a prohibited pattern still blocks the commit outside a Bashy shell.
