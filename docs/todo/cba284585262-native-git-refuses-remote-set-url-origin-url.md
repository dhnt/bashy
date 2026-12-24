---
id: cba284585262
kind: bug
title: Native git refuses remote set-url origin URL
seq: 5032
status: done
priority: p1
created: 2026-12-22T10:44:55.271261Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 1
closed: 2026-12-24T03:00:43.846681Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:45.725446Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: still refused. set-url NAME URL only.

## Original

Reproduced in 12 independent clones during bootstrap. bashy git remote set-url origin https://github.com/dhnt/appstore.git returns unsupported. Implement native remote URL replacement and compare exit, output and resulting configuration with upstream git.
