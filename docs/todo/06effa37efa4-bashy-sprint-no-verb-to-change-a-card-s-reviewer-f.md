---
id: 06effa37efa4
kind: task
title: 'bashy sprint: no verb to change a card''s reviewer field (MB19277 needs claude-fable5.2 replaced on open sprints)'
seq: 4624
status: todo
priority: p1
created: 2026-12-16T04:17:14.838092Z
---

Sprint 898 card shows 'reviewer: claude-fable5.2'. Owner rule MB19277: replace that default reviewer on all open sprints. 'bashy sprint edit' has --owner/--title/--spec/--acceptance/--epic/--primary-goal but no --reviewer; no other verb sets it. Expected: 'bashy sprint edit 898 --reviewer NAME' (validated against bashy agent list) recorded on the thread. Workaround in use: 'bashy sprint review ... --exclude-agent claude-fable5.2' per submission.
