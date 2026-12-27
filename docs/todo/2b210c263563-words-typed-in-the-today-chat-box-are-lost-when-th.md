---
id: 2b210c263563
kind: bug
title: Words typed in the Today chat box are lost when the person leaves the page
seq: 1798146176
status: todo
created: 2026-12-27T18:25:12.952419Z
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
---

Owner, 2026-12-27. Root cause: unsent text was kept only in the page's memory, so opening another page of the console threw it away. Fix: keep it per agent in the browser tab's session storage, open that agent again on return, drop it once sent or cleared. Contract: today-chat A-168.
