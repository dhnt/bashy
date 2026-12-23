---
id: 49389c3d55ff
kind: security
title: scrub gate passes without scanning when git diff --cached is refused by the native git engine
seq: 5117
status: done
priority: p0
created: 2026-12-23T19:24:23.054243Z
closed: 2026-12-23T19:41:06.38438Z
---

Seen 2026-12-23. Run as 'bash script/scrub-gate.sh' inside a bashy shell, git diff --cached --name-only --diff-filter=ACMR is refused by the pure-Go git engine. The error is inside a process substitution, so set -e does not see it; the file list is empty and the gate exits 0. It is documented as fail-closed. Confirmed the same day: the pre-commit hook took the same path during a host git commit started from a bashy shell, printed the refusal and let the commit continue. Fix where the cause lives: the gate must fail when its git command fails, and the native engine should serve or delegate these flags. Test: a planted address is refused with each engine, and a failing git makes the gate exit non-zero.

## Root cause (2026-12-23)

1. Product defect (`script/scrub-gate.sh`): both `git ls-files` and `git diff --cached --name-only --diff-filter=ACMR` ran inside process substitutions (`mapfile -t files < <(...)`). Bash `set -euo pipefail` ignores the exit status of a process substitution, so a failed `git` produced an empty `files` array and exited 0 without scanning.
2. Product defect (`yoke/git`): `nativeDiff` returned `ErrUnsupported` whenever `loadPorcelainState` set `ps.unsupported` (reproduced with a staged rename, `unsupportedRenames`), even for `diff --cached --name-only --diff-filter=ACMR` where keeping `A` and `R` while dropping `D` yields the exact same path list as host git without rename detection. `Exec` also did not mark `diff --cached --name-only` with `errCompatibilityFallback`, so `ExecOrExternal` returned an error instead of delegating unsupported cases to host git.

## Verified and closed (2026-12-23)

Checked independently at umbrella f02354d3 and yoke 4f06fc73, in a fresh clone: planted address refused, clean set passes, failing git refused; yoke ./git Diff, Parity and Exec tests pass. Three further gaps are todo 86046e6dfc61.
