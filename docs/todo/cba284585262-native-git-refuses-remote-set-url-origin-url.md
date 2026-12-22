---
id: cba284585262
kind: bug
title: Native git refuses remote set-url origin URL
seq: 5032
status: todo
priority: p0
created: 2026-12-22T10:44:55.271261Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic, darwin process-substitution hang (both before the certification freeze), then bashy git parity 2'
---

Reproduced in 12 independent clones during bootstrap. bashy git remote set-url origin https://github.com/dhnt/appstore.git returns unsupported. Implement native remote URL replacement and compare exit, output and resulting configuration with upstream git.
