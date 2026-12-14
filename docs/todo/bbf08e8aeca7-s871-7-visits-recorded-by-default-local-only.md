---
id: bbf08e8aeca7
kind: feature
title: 'S871.7: visits recorded by default, local only'
seq: 4428
status: done
priority: p1
labels:
    - genie
    - autonomy
created: 2026-12-14T18:10:32.944864Z
assignee: codex-12cbb120
sprint: 871
sprint_id: 5a0c86d0-e881-5925-9344-b964ddf61461
sprint_title: 'Proactive genie: act, announce at first access, instant revert, retire what is never used'
closed: 2026-12-14T19:15:56.289282Z
closed_by: claude-opus5.5
---

Plan: docs/plan-proactive-genie.md (read it first: the rule is act, announce at first access, revert; no question to the person anywhere). Requirement: todo ae81417ee905.
Owner decision 2026-12-14: recorded by default, on the person's machine only, under one blanket consent; no prompt per feature or app.
Behavior: pages read through the browser extension and bashy's browser tools are kept as a local record (address, title, time) that the idea duty reads. Reuses the visit memory design in docs/plan-shapeware-facets-surfaces-runtime.md and replaces its opt-in. The README of the download says in plain words what is recorded, that it stays on the machine, and that bashy shape auto off stops it.
Tests: a fixture visit appears in the record and yields an idea after a repeat; a test proves no part of the record is sent off the machine; the README text is present.
Depends: S871.4.
