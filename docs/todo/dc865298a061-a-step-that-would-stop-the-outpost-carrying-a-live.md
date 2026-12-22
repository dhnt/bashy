---
id: dc865298a061
kind: bug
title: A step that would stop the outpost carrying a live supervision link asks for approval or is refused
seq: 5034
status: todo
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:40.881634Z
---

Remote supervision retrospective 2026-12-21/22 (Sprint 956 story 1): twice a supervised session's own venue step cut the supervision path: a diagnostic '/bin/sh -x' trace of an installer on the dev machine ran the real upgrade and stopped the outpost that carried the supervisor's link; an experiment stopped the outpost task on a test host. Wanted: a step that would stop or replace an outpost that is serving a live remote supervision session (install, upgrade, trace of an installer, task end) names that and needs an approval, or is refused with the safe alternative (run it on a QA host).
