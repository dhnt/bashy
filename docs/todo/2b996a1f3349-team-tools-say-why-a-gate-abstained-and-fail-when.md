---
id: 2b996a1f3349
kind: bug
title: 'Team tools: say why a gate abstained, and fail when a handoff was not taken'
seq: 1798146152
status: todo
priority: p2
labels:
    - dhnt-lang
created: 2026-12-27T11:25:52.682183Z
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
---

Found 2026-12-27, installed v1.0.0-rc.64-dev.
1. `bashy gate` with a check that passes silently (true, grep -q, test -f) prints ABSTAIN and exits 3, as for a failure, with no reason. By design (gate.go: no output is not evidence), but neither the output nor --help says so. Print the reason and the fix.
2. `bashy resume --claim` when another agent already holds the handoff prints who holds it but exits 0, so a script takes it for success. Exit non-zero.
3. "manager fallback: X is L3 (no L4 free)" is printed without checking whether an L4 is free. Say only what is known.
