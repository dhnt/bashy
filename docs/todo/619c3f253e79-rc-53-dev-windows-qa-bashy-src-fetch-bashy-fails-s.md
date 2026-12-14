---
id: 619c3f253e79
kind: task
title: 'rc.53-dev Windows QA: ''bashy src fetch bashy'' fails ''src: move ...\.bashy\src\bashy to ...\src\github.com\qiangli\bashy: rename ...: Access is denied.'' Root cause: the host''s running outpost supervisord runs bashy --bashsharp ...\.bashy\src\bashy\optional\otel\otel.bsh from the legacy flat checkout; Windows refuses to rename a directory with open files. Every Windows outpost host hits this on upgrade; src fetch fails and the error gives no fix. Fix in yoke pkg/src/layout.go relocateCheckout: a rename that fails because the tree is in use (Windows access denied / sharing violation, EBUSY) keeps the legacy checkout working for this run, prints why and how to finish the move, and retries on a later run; never fails the command'
seq: 4262
status: done
priority: p0
created: 2026-12-13T10:13:08.777487Z
assignee: codex-gpt6.2-sol
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-14T04:31:42.728617Z
closed_by: claude-opus5.5-s849
---
