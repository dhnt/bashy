---
id: a19ee3689618
kind: bug
title: sprint comment records a reviewer's comment under the conductor's name
seq: 4851
status: todo
priority: p2
labels:
    - workflow
created: 2026-12-18T23:29:58.397457Z
---

Seen in Sprint 929, 2026-12-18. The reviewer seat ran 'bashy sprint comment 929 --kind review -m TEXT' with its own agent identity set; every entry shows on the thread as the manager's seat, kind review. A reader takes the manager to have reviewed its own work. 'sprint review-result' records the right seat. Expected: the comment carries the caller's seat, as review-result does.
