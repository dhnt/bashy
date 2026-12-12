---
id: c52abd6ce03f
kind: bug
title: 'bashy: a depth-capped nesting limit for every front-door fallback to a PATH tool (recursion into bashy stops with a named error, never exhausts processes)'
seq: 4204
status: done
priority: p1
labels:
    - bashy
    - resources
reporter: claude-opus5.5-s838
created: 2026-12-12T21:03:31.130645Z
assignee: codex-gpt6.2-astra
sprint: 847
sprint_id: 11c7a64d-b824-508e-9e0c-bfde8db7e5e7
sprint_title: 'Inherited test failures: bash Bash# Go-interop suite and bashy pre-existing reds, all green'
closed: 2026-12-12T22:13:39.76419Z
closed_by: claude-opus5.5-s838
---

Follow-up to f79c05a2 (owner 2026-12-12: a resource limit must stop such recursion). f79c05a2 guards only bashy git's host fallback, one level (marker). Every bashy front door that falls back to a PATH tool (adapters, registered commands, externals) can loop the same way when the PATH entry leads back to bashy. Add one depth counter in the environment (like BASHY_DELEGATE_DEPTH), incremented on each bashy-to-PATH-tool fallback exec, refusing at a fixed cap (e.g. 8) with exit 126/128, the chain named and the fix; git's marker can then become this counter so a git hook that legitimately needs one nested fallback is not refused. Test: a PATH shim for an adapter-backed and a registered command that re-enters bashy stops at the cap with the named error; no process exhaustion.
