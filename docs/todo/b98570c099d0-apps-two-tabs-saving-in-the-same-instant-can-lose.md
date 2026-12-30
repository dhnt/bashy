---
id: b98570c099d0
kind: bug
title: 'Apps: two tabs saving in the same instant can lose a recent app or a star'
seq: 1798146315
status: todo
priority: p3
labels:
    - today
created: 2026-12-30T09:34:37.510905Z
---

Found by Zephyr in the review of 9ab56d4a. app.js toggleFav, recordVisit and the theme button compute the new value from the page's own copy of the settings; the storage event of the other tab normally refreshes it first. Pattern to follow: change() in page_links.js, which reads again before each write.
