---
id: e4b9e34f9df1
kind: feature
title: 'S871.1: fast revert to the last known good version'
seq: 4422
status: done
priority: p1
labels:
    - genie
    - autonomy
created: 2026-12-14T18:10:29.938362Z
assignee: codex-12cbb120
sprint: 871
sprint_id: 5a0c86d0-e881-5925-9344-b964ddf61461
sprint_title: 'Proactive genie: act, announce at first access, instant revert, retire what is never used'
closed: 2026-12-14T19:15:26.452259Z
closed_by: claude-opus5.5
---

Plan: docs/plan-proactive-genie.md (read it first: the rule is act, announce at first access, revert; no question to the person anywhere). Requirement: todo ae81417ee905.
Behavior: bashy shape undo to the last known good version switches the active version without re-running checks when that version's verification is on record and the data schema is unchanged, reusing its retained build; the time taken is recorded. Any other undo keeps today's verified path (src.UndoSealed, yoke/pkg/src/restore_sealed.go).
Tests: a revert runs no check and reports its recorded time; a target failing either condition takes the verified path.
