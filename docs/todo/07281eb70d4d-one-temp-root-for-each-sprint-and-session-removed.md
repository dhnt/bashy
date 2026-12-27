---
id: 07281eb70d4d
kind: feature
title: One temp root for each sprint and session, removed when the work ends
seq: 1798146130
status: todo
priority: p1
labels:
    - disk
created: 2026-12-27T08:37:47.623772Z
sprint: 992
sprint_id: 434b5f0c-3594-53de-8379-e65c207ee861
sprint_title: 'bashy fits a small computer: it watches, cleans up and reminds who caused the growth'
---

See docs/plan-bashy-fits-a-small-computer.md, story 2. Every leftover gets an owner. Includes the shell's pipe files (sh-np-*, 118,000 left behind). Related: 95a61d1f2176, 1fc26dc9fb7b.

The root is BASHY_TEMP, defined in the plan, "Where bashy may read and write". This story adds the setting; ff912c0a moves the other paths.
