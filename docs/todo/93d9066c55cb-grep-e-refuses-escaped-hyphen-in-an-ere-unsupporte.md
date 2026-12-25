---
id: 93d9066c55cb
kind: bug
title: 'grep -E refuses \- (escaped hyphen) in an ERE: ''unsupported ERE escape \-''; GNU and BSD grep match a literal -'
seq: 4999
status: todo
priority: p2
labels:
    - coreutils
reporter: claude-2de4b155
created: 2026-12-21T19:04:48.638596Z
---

Found 2026-12-21 (Sprint 385, kit local-tools test under bashy). The form is in the POSIX harness kit (bashy sibling-contract helper): grep -oE "\-X '?[A-Za-z0-9_./-]+\.SYM=" FILE. bashy grep exits 2 with 'grep: unsupported ERE escape \-'. GNU grep matches a literal '-' and exits 0 (3.8+ may warn 'stray \ before -'); BSD grep also exits 0. Refused legitimate form: p0 under the owner rule. Expected: \- matches a literal hyphen, exit 0 (GNU's warning is optional). Test: the kit form on a fixture with -X 'pkg.Sym=v'. Not on the targeted licensed run's local path.
