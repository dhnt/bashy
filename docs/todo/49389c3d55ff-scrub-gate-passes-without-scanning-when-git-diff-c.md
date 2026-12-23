---
id: 49389c3d55ff
kind: security
title: scrub gate passes without scanning when git diff --cached is refused by the native git engine
seq: 5117
status: todo
priority: p1
created: 2026-12-23T19:24:23.054243Z
---

Seen 2026-12-23. Run as 'bash script/scrub-gate.sh' inside a bashy shell, git diff --cached --name-only --diff-filter=ACMR is refused by the pure-Go git engine. The error is inside a process substitution, so set -e does not see it; the file list is empty and the gate exits 0. It is documented as fail-closed. Confirmed the same day: the pre-commit hook took the same path during a host git commit started from a bashy shell, printed the refusal and let the commit continue. Fix where the cause lives: the gate must fail when its git command fails, and the native engine should serve or delegate these flags. Test: a planted address is refused with each engine, and a failing git makes the gate exit non-zero.
