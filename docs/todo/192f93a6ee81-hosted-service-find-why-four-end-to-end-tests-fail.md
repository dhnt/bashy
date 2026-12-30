---
id: 192f93a6ee81
kind: task
title: 'Hosted service: find why four end-to-end tests fail'
seq: 1798146189
status: done
priority: p0
labels:
    - hosted
created: 2026-12-27T18:59:06.002116Z
assignee: claude-opus5.6
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
closed: 2026-12-29T21:21:22.456906Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T21:20:57.996167Z
---

Owner 2026-12-27: back in Sprint 993 for v1.0.0.

They failed in the same way on the previous live version, so the last update did not cause them. Details, and the record of each cause, are in the private service repository (todo 9c4e1f7a2b60). A fifth is explained: the test used older machine software.
Accept: a cause recorded for each before anything is changed; then fixed where the cause lives.

2026-12-28: moved to Sprint 996 as p0, to be sorted out before v1.0.0. The logs of the four runs are saved privately.
