---
id: 1872c2f9df99
kind: bug
title: sprint review fails with 'cannot verify review launch' when the reviewer's family is over its instance cap
seq: 4870
status: todo
priority: p1
labels:
    - workflow
created: 2026-12-19T01:38:28.0012Z
---

Root cause found 2026-12-18 on Sprint 930. 'bashy sprint review' picked codex-gpt6-sol, created its run and refused with 'cannot verify review launch for codex-gpt6-sol'; the run's wrapper was dead with no log. Chain: (1) the family had 16 active instance records against a cap of 8 ('bashy instance open codex-gpt6-sol' says so); (2) weaveOpenRunInstance treats a failed open as not fatal and clears the run's instance (yoke/pkg/weave/weave_instance.go); (3) launchSprintReview requires an instance before launch (yoke/pkg/weave/sprint_assign.go) and reports only that it cannot verify the launch. The error names neither the cause nor a fix, and the refused run is left in 'working' with a dead wrapper. Wanted: the refusal carries the cap error and its two repairs (bashy instance retire UUID, or BASHY_INSTANCE_CAP), and the run is not left half started.
