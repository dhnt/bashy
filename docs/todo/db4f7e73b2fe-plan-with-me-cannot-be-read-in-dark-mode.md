---
id: db4f7e73b2fe
kind: bug
title: Plan with me cannot be read in dark mode
seq: 1798146307
status: done
priority: p1
labels:
    - today
created: 2026-12-30T05:54:55.480954Z
assignee: claude-opus5.6
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
closed: 2026-12-30T09:44:49.143665Z
closed_by: claude-opus5.6
---

Owner, 29 Dec: in dark mode the Plan with me panel on the Sprint page is light and its text cannot be read. Cause: since every page has the picture background (yoke 96a0ce35, Sprint 1003), words need a card under them; the rule in app.css named the other boxes, not #bd-plan, so light words stood on the light sky. Fix: the panel is in the rule. Check: TestNoWordsOnTheBackground opens Sprint (panel open) and Team in dark mode and finds any words that stand on the picture; red before the fix, green after.
