---
id: b7b51ee0c3e1
kind: bug
title: An older Today registration (no contract.bsh/checks) is never refreshed on upgrade, so shape verify today fails 'the base contract declares no effect cap' forever
seq: 4300
status: done
priority: p2
labels:
    - shaping
    - today
    - upgrade
reporter: claude-opus5.5-s849
created: 2026-12-13T15:32:08.888523Z
assignee: claude-fable5.2
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T16:53:19.437315Z
closed_by: claude-opus5.5-s849
---

Found by Sprint 849 G9: the dev box's ~/.bashy/src/today was imported before Today carried contract.bsh and checks/go.bsh (its tree is cmd, go.mod, shaped.json, site.json). bashy-defaults apply installs Today only when the registration is missing, so an upgraded host keeps the old base and every wish fails verify with an error that has no fix. A fresh install (src fetch + defaults apply) gets contract.bsh and passes. Fix to decide: defaults apply --upgrade refreshes the shaped base of Today/Tasks through fleet.SeedShapedSource-style base refresh (pristine moves, principals' revisions stay), and the verify error names that command. Classification: product defect (upgrade path).
