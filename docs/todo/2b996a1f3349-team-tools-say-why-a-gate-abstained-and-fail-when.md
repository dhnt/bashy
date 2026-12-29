---
id: 2b996a1f3349
kind: bug
title: 'Team tools: say why a gate abstained, and fail when a handoff was not taken'
seq: 1798146152
status: done
priority: p2
labels:
    - dhnt-lang
created: 2026-12-27T11:25:52.682183Z
assignee: codex-gpt6.3-astra
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T13:08:30.043941Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-28T12:45:59.88964Z
---

Found 2026-12-27, installed v1.0.0-rc.64-dev.
1. `bashy gate` with a check that passes silently (true, grep -q, test -f) prints ABSTAIN and exits 3, as for a failure, with no reason. By design (gate.go: no output is not evidence), but neither the output nor --help says so. Print the reason and the fix.
2. `bashy resume --claim` when another agent already holds the handoff prints who holds it but exits 0, so a script takes it for success. Exit non-zero.
3. "manager fallback: X is L3 (no L4 free)" is printed without checking whether an L4 is free. Say only what is known.
