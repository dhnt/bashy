---
id: abcf2d3fc1c3
kind: feature
title: 'S871.3: the genie wish source, on for every shaped app, never raises an approval'
seq: 4424
status: done
priority: p1
labels:
    - genie
    - autonomy
created: 2026-12-14T18:10:30.956542Z
assignee: codex-12cbb120
sprint: 871
sprint_id: 5a0c86d0-e881-5925-9344-b964ddf61461
sprint_title: 'Proactive genie: act, announce at first access, instant revert, retire what is never used'
closed: 2026-12-14T19:15:35.246581Z
closed_by: claude-opus5.5
---

Plan: docs/plan-proactive-genie.md (read it first: the rule is act, announce at first access, revert; no question to the person anywhere). Requirement: todo ae81417ee905.
Behavior: shape wish --source genie. Under it autoDecide (yoke/pkg/shape/autonomy.go) activates a passing candidate on every shaped app and never raises an approval: a candidate with an outside effect (destroy, spend, cred, priv), a change to the app's checks, or a stored-data change the previous version cannot read is dropped with a recorded reason. shape-lint, conform where a contract exists, and the starter bar (a CLI verb and MCP for every operation) join the gate. One unseen genie change per app at a time. bashy shape auto off stops it.
Tests: one per rule; a second genie wish for an app with an unseen change waits; no approval is raised in any case.
