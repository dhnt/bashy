---
id: 80298b838ce5
kind: feature
title: 'S871.5: retire what is never used, and learn from Keep and Put it back'
seq: 4426
status: done
priority: p1
labels:
    - genie
    - autonomy
created: 2026-12-14T18:10:31.949766Z
assignee: codex-12cbb120
sprint: 871
sprint_id: 5a0c86d0-e881-5925-9344-b964ddf61461
sprint_title: 'Proactive genie: act, announce at first access, instant revert, retire what is never used'
closed: 2026-12-14T19:15:48.22815Z
closed_by: claude-opus5.5
---

Plan: docs/plan-proactive-genie.md (read it first: the rule is act, announce at first access, revert; no question to the person anywhere). Requirement: todo ae81417ee905.
Behavior: a genie change the person never reaches is undone quietly after the window and never announced (proposed, owner may change: five opens of the app without reaching the feature; 30 days for a new app never opened). Put it back writes a precedent the idea duty reads; Keep or continued use strengthens that kind of signal. bashy shape auto log reports kept, reverted and retired counts and the revert time.
Tests: fixture tests for each outcome.
Depends: S871.2.
