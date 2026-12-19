---
id: 777974e64838
kind: bug
title: shape wish src/REPO builds on a stale base without saying so
seq: 4857
status: done
priority: p1
labels:
    - shaping
created: 2026-12-19T00:26:14.229732Z
closed: 2026-12-19T00:31:13.370239Z
---

Found 2026-12-18 running Sprint 930 story S930.2 through the shaping lane (bashy shape wish src/yoke). The lane's managed copy of yoke was at an older commit than the story needed; nothing said which commit a wish builds on. Fix: the wish prints the base commit, its date and the command that moves it (bashy src upgrade REPO COMMIT).
