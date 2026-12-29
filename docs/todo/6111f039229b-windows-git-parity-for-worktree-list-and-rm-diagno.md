---
id: 6111f039229b
kind: task
title: Windows Git parity for worktree list and rm diagnostics
seq: 1798146125
status: done
priority: p2
created: 2026-12-27T00:33:06.61951Z
assignee: codex-gpt6.1-terra
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
closed: 2026-12-29T17:28:56.576372Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: codex-gpt6.1-terra
submitted: 2026-12-29T12:27:49.675071Z
---

TestVerbsFromASubfolder reports native backslashes and padding versus host Git forward slashes. TestNativeRm_MatchesHostGit compares diagnostics for escaping paths and NUL as a pathspec file. Both commands refuse the invalid removals with exit 128, but the normalized diagnostics differ. Separate path normalization in the test from actual command differences.

## State, 2026-12-28

No finished work found. Stays in Sprint 980 (owner, 2026-12-29).
