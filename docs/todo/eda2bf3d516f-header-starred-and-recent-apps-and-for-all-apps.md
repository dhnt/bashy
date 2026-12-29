---
id: eda2bf3d516f
kind: enhancement
title: 'Header: starred and recent apps, and ... for all apps'
seq: 1798146260
status: todo
priority: p2
labels:
    - today
created: 2026-12-29T14:06:20.153393Z
---

Plan: docs/plan-meet-one-room.md, step 1. The apps page already keeps favourites and recents (yoke pkg/webconsole/artifact/app.js); the header of every page shows the same lists: starred first in the person's order, two or three recent, then all apps. Nothing moves while the page is open. Check first where the lists are kept: they must be the same on every page. Accept: a browser test stars an app and finds it in the header of Today, Sprint, Team and Meet, also at phone width.
