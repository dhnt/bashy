---
id: bf8361e4b566
kind: bug
title: 'bashy apps: a call stopped at its time limit leaves the tool under it running'
seq: 5203
status: todo
priority: p2
created: 2026-12-24T11:07:47.105932Z
---

Seen 2026-12-24 (story d6ac00152047): examples/apps command() kills only the bashy it started. The adapter below it (bashy --bashsharp, then the compiled program) keeps running with parent 1 and can still register an app after 'apps add' answered 'source timed out'. bashy main then undoes the registration and tells the person to check with bashy toolbox list, but the late case stays open. Wanted: stop the whole process group (Windows: job object) in command() and commandText(). Done when a test stops a call halfway and no process of it is left. After the release.
