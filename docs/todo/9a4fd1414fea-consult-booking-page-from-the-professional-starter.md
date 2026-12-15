---
id: 9a4fd1414fea
kind: task
title: Consult booking page from the professional starter; no third-party scheduler
seq: 4498
status: todo
priority: p1
labels:
    - directory
created: 2026-12-15T17:31:20.51993Z
---

Owner 2026-12-15: dhnt/bashy does not use a third-party calendar or scheduling service; it builds its own, which also shows software shaping. The shipped professional starter (bashy/examples/professional) already has services, weekly hours, a slot grid, book, confirm and decline. Shape one copy into the owner's page for a free two-hour setup and consulting session. Known limits of the starter that a caller in another region will hit: time zones other than the server's, reminders, calendar sync (README non-goals). Close them by shaping, generic in the starter and not per app, and record each shaping step as showcase evidence. Verification: sandbox e2e, a stand-in visitor in another time zone books a two-hour slot from a bare link and through an assistant; the owner confirms; both see the same time.
