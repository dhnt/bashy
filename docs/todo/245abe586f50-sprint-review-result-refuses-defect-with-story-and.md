---
id: 245abe586f50
kind: bug
title: sprint review-result refuses --defect with --story and does not say so
seq: 4874
status: todo
priority: p3
labels:
    - workflow
created: 2026-12-19T02:47:57.64921Z
---

Seen 2026-12-18 on Sprint 931. 'bashy sprint review-result N --story ID --verdict request-changes --defect FILE:LINE' is refused with the general usage line. The cause is in yoke/pkg/weave/sprint_planted.go: --defect and --overturned are accepted only with --run. The error should say that --defect needs --run REPO#ID, or a story verdict should take a defect.
