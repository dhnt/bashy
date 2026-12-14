---
id: 20cc28d59217
kind: feature
title: 'S871.2: banner at first access with Keep and Put it back'
seq: 4423
status: done
priority: p1
labels:
    - genie
    - autonomy
created: 2026-12-14T18:10:30.438124Z
assignee: codex-12cbb120
sprint: 871
sprint_id: 5a0c86d0-e881-5925-9344-b964ddf61461
sprint_title: 'Proactive genie: act, announce at first access, instant revert, retire what is never used'
closed: 2026-12-14T19:15:43.827415Z
closed_by: claude-opus5.5
---

Plan: docs/plan-proactive-genie.md (read it first: the rule is act, announce at first access, revert; no question to the person anywhere). Requirement: todo ae81417ee905.
Behavior: the first time the person opens the app after a genie change, the page shows one banner from State.Notices (yoke/pkg/shape/state/store.go): what is new and why in one line from the evidence, with Keep and Put it back. The app's MCP tool result carries the same notice so a vendor assistant says it; put it back in words reaches shape_undo. First access is recorded. Nothing is added to today or a digest.
Tests (browser, gate host): the banner shows once; each control works; today is unchanged.
