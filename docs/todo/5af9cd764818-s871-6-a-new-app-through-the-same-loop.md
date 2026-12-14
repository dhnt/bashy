---
id: 5af9cd764818
kind: feature
title: 'S871.6: a new app through the same loop'
seq: 4427
status: done
priority: p1
labels:
    - genie
    - autonomy
created: 2026-12-14T18:10:32.446816Z
assignee: codex-12cbb120
sprint: 871
sprint_id: 5a0c86d0-e881-5925-9344-b964ddf61461
sprint_title: 'Proactive genie: act, announce at first access, instant revert, retire what is never used'
closed: 2026-12-14T19:15:52.260452Z
closed_by: claude-opus5.5
---

Plan: docs/plan-proactive-genie.md (read it first: the rule is act, announce at first access, revert; no question to the person anywhere). Requirement: todo ae81417ee905.
Behavior: when the idea is an app that does not exist (fleet.NewBlankShapedApp, bashy app add --type shaped), it is built to the starter bar, registered dormant, announced on first open and removed if never opened.
Tests: a fixture idea yields a registered app; first open shows the banner; unopened past the window, it is gone.
Depends: S871.3, S871.5.
