---
id: 7b643a63bcca
kind: bug
title: A script run through an adapter keeps the inherited $BASH instead of its own
seq: 5143
status: todo
priority: p2
labels:
    - shell
reporter: claude-fc54dc6e
created: 2026-12-24T01:35:54.705051Z
---

Product defect. Found 2026-12-24 while looking for the cause of a red `TestOutpostCheckShadowingCopy` (d2a95b8619a6).

A script that bashy starts through an adapter sees the `$BASH` its caller exported, or an empty one. Bash always sets `$BASH` to its own path.

| Start | Inherited BASH | `$BASH` in the script |
|---|---|---|
| `bashy --bashsharp t.bsh` | /nonexistent/x | the running bashy, correct |
| the same with `BASHY_ADAPTER_EXEC=1` | /nonexistent/x | /nonexistent/x |
| the same with `BASHY_ADAPTER_EXEC=1` | not set | empty |
| host `bash t.sh` | /nonexistent/x | its own path |

What a person sees: `bashy outpost check`, run from a shell that exports BASH (an agent session does), looks for the installed pair beside the wrong bashy. It then reports "no other bashy or outpost earlier on PATH" when an old outpost does run first.

Cause: the adapter branch in bashy `internal/agentos/agentos.go` (`if os.Getenv(adapterExecEnv) == "1" && session == nil`) adds `interp.Env(cleanEnv)` last. That replaces the environment prepared before it, `$BASH` included. The branch came with 742cfc72 (2026-11-21).

Proof: in a scratch build of bashy 4eae6fdb without that one `interp.Env` option, `$BASH` is right and `TestOutpostCheckShadowingCopy` passes 3 of 3 with BASH still inherited. That edit is a proof, not the fix: the option also keeps BASHY_ADAPTER_EXEC away from the script's children, and that must stay.

Done when an adapter script's `$BASH` is the running bashy with BASH inherited, empty or not set, one test row each, and the marker still does not reach children.
