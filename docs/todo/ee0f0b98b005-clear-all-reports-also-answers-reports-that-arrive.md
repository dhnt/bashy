---
id: ee0f0b98b005
kind: bug
title: Clear all reports also answers reports that arrived after the page was drawn
seq: 5169
status: todo
priority: p3
reporter: claude-44adbcd5
created: 2026-12-24T06:55:53.576246Z
---

From the review of 0f9bac257239. The set is the server's at the moment of the click, so a report raised after the page was drawn is marked as seen though nobody saw it. Reports only, never a request. Smallest fix: the page sends the ids it shows, the server clears the clearable ones among them.
