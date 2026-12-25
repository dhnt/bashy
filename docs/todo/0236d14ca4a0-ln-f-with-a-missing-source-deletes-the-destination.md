---
id: 0236d14ca4a0
kind: question
title: 'ln -f with a missing source deletes the destination: keep the literal POSIX order or check first'
seq: 1798146030
status: todo
priority: p2
labels:
    - coreutils
created: 2026-12-25T02:04:30.068999Z
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
---

Found 2026-12-24 while fixing 55f7ccc649cc; not started. ln -f missing a, and ln -f folder a, delete a and then fail with exit 1. GNU 9.4 and 9.13 keep a. Ours is deliberate: TestLnForceRemovalPrecedesLinkErrorAndProcessingContinues pins the POSIX order, unlink first and link second. Decision needed: keep the literal order, or check the source first and change that test. It matters for certification, so it was left alone.
