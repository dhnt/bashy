---
id: 1ff89c558bef
kind: feature
title: S868-A1 bashy ui renders a script as one view
seq: 4403
status: done
priority: p1
labels:
    - ui
created: 2026-12-14T17:02:06.123122Z
assignee: codex-fb3415b3
sprint: 868
sprint_id: 38daaef1-733c-5785-9884-af39c685b295
sprint_title: 'Views on request: a generated view for every script'
closed: 2026-12-14T17:40:01.33646Z
closed_by: claude-opus5.5
---

Spec: docs/plan-views-on-request.md.
Problem: bashy ui accepts one tool name, so a request that takes several commands has no generated view; an assistant either pastes raw output or writes HTML by hand.
Behavior: bashy ui -c 'SCRIPT', bashy ui FILE and bashy ui - run the script in bashy under the caller's normal gates and read its output as a stream of JSON values. One value renders as now. Several values render as one section each, titled by the command that produced the value when bashy can tell, else by the top-level key, else numbered. Output that is not JSON becomes a text block. --surface, --json and -o work as for a tool. A failing step names itself and the command that fixes it; the exit is non-zero.
Reuses: the existing view document and its section block, the existing renders and window code; new code is the argument form and a stream reader beside the single-value reader.
Verification: unit tests on the stream reader (one value, several, mixed text, bad JSON). Sandbox e2e: three commands give one view with three titled sections, and the JSON, terminal and web renders agree. Existing bashy ui tests stay green.
