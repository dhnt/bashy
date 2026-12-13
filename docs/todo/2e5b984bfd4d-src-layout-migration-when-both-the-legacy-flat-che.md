---
id: 2e5b984bfd4d
kind: bug
title: 'src layout migration: when both the legacy flat checkout (~/.bashy/src/bashy) and the new-layout one (src/github.com/qiangli/bashy) exist, every bashy call warns ''cannot move ... destination already exists'' with no fix. Seen on the dev box after upgrading rc.51 -> rc.56: both clean, pristine, at the same commit (6966ee1b). Fix: if both are clean at the same commit, retire the legacy one (rename aside) and continue; otherwise keep both and name the command that resolves it. Errors-say-how-to-fix.'
seq: 4343
status: done
priority: p1
created: 2026-12-13T19:52:54.2996Z
assignee: claude-opus5.5-s849
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T20:06:31.589963Z
closed_by: claude-opus5.5-s849
---
