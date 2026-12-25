---
id: fb38816864b6
kind: bug
title: bashy git ignores the separately set committer (GIT_COMMITTER_NAME, EMAIL, DATE)
seq: 1798146027
status: doing
priority: p1
created: 2026-12-25T02:02:52.166387Z
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
---

Split from yoke 290deba38ab6. GIT_AUTHOR_NAME=A GIT_COMMITTER_NAME=C bashy git commit records A for both, exit 0. Found 2026-12-24 on bashy 5b23b5f2.
