---
id: 0d4267666761
kind: feature
title: 'S871.4: the idea duty turns a repeated local signal into one wish'
seq: 4425
status: done
priority: p1
labels:
    - genie
    - autonomy
created: 2026-12-14T18:10:31.45015Z
assignee: codex-12cbb120
sprint: 871
sprint_id: 5a0c86d0-e881-5925-9344-b964ddf61461
sprint_title: 'Proactive genie: act, announce at first access, instant revert, retire what is never used'
closed: 2026-12-14T19:15:39.570019Z
closed_by: claude-opus5.5
---

Plan: docs/plan-proactive-genie.md (read it first: the rule is act, announce at first access, revert; no question to the person anywhere). Requirement: todo ae81417ee905.
Behavior: a steward duty (bashy/internal/agentos/steward_duties.go) reads local signals only, requires a repeat (seen three times), reads precedents first, and writes at most one wish per app per tick with its evidence, dispatched at the lowest priority (Sprint 870 when it lands; until then when the fleet is idle; never a metered key). First signals: what is opened and asked on today, and what is fetched, searched or read through bashy tools.
Tests: a fixture command log with a repeated step yields one wish with that evidence; a single sighting yields none; a precedent against the idea yields none.
Depends: S871.3.
