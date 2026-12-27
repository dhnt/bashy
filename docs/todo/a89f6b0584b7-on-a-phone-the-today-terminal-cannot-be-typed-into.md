---
id: a89f6b0584b7
kind: bug
title: On a phone the Today terminal cannot be typed into after Take the keyboard
seq: 1798146178
status: done
created: 2026-12-27T18:36:28.966195Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-27T18:59:29.766699Z
closed_by: claude-opus5.6
---

Owner, 2026-12-27. Root cause: the focus moved to the terminal only after the computer answered, outside the tap, so an iPhone showed no keyboard; and several phone keyboards send text, delete and Enter in a form the terminal drops on purpose. A phone also has no Esc or arrows. Fix: on a touch screen, taking the keyboard opens an ordinary typing line inside the tap, with a row of Esc, Tab, arrows, delete, Ctrl+C and Enter. Contract: today-chat A-157 and A-169.
