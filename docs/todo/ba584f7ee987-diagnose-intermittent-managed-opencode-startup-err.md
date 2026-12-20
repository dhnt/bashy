---
id: ba584f7ee987
kind: bug
title: Diagnose intermittent managed OpenCode startup error before the first prompt
seq: 4934
status: done
priority: p0
created: 2026-12-20T11:40:21.628234Z
closed: 2026-12-20T12:33:14.725939Z
---

2026-12-20, claude-fable5.2: ROOT CAUSE CONFIRMED, and the earlier note (a background server of another version) was wrong: stopping that server changed nothing. Reproduced on demand: from a git repository, the managed opencode 1.18.35 started with --auto --print-logs --log-level DEBUG logs 'SQLiteError: no such column: project_id' ten times and then prints 'Unexpected server error'. From a folder that is not a repository (a scratch folder, the home folder) the same binary reaches 'Ask anything'. Cause: the system package manager's opencode on this machine is 2.4.1, both versions use the same data folder ($XDG_DATA_HOME/opencode, default $HOME/.local/share/opencode), and the newer version changed the database schema that the older one then queries. Classification: product defect in bashy's managed install (it shares mutable state with whatever other opencode version is on the machine). Proof of the fix direction: with XDG_DATA_HOME pointed at a separate folder holding only a copy of auth.json, the managed binary starts cleanly in the same repository. Fix options: (a) bashy launches its managed opencode with its own data folder and carries the sign-in file over, or (b) the managed pin moves to the version the machine already has; (a) survives the next system upgrade. Either way, bashy should print the vendor's logged cause (the SQLite line), not only its last screen line.

Resolution (codex). Yoke 083ee9f3 isolates managed OpenCode under a dedicated XDG data root, imports only auth.json before first database creation, and surfaces the vendor SQLite diagnostic for a generic interactive server error. Bashy 04d21435 includes both adapter pins. A copied system database rejected workspace.project_id and the managed CLI logged the missing column with workspace support enabled. The error can also occur without a fatal exit. Two launches in a Git checkout through the rebuilt shortcut and chat adapters reached the prompt, exited 0, passed the workspace query, preserved fixture sign-in and left the source database unchanged. Focused tests passed. All 65 sibling checks in sync.
