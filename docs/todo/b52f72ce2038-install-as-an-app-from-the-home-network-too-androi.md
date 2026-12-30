---
id: b52f72ce2038
kind: feature
title: Install as an app from the home network too (Android needs https at home)
seq: 1798146304
status: todo
priority: p2
labels:
    - today
    - phone
created: 2026-12-30T04:18:44.008024Z
sprint: 1006
sprint_id: 73990730-1310-5fd6-940e-73cb6b149ed5
sprint_title: Install the pages as an app from the browser (iPhone and Android)
---

Owner, 2026-12-29: also for local network access. Planned only; not started.

On the home network the page is plain http. An iPhone adds it to the Home Screen all the same. Android installs an app only from https; from http it makes a shortcut that opens a browser tab.

Decide first (short design, one page, security read by the supervisor), then build:
A. The installed app starts at the remote address and goes to the computer directly when both are on the same network.
B. A real certificate for a name of this computer under our own domain, as other home servers do.
C. Leave Android at home a shortcut and say so.
No self-made certificate the person must trust by hand.
Check: does A break the browser's rules for https pages calling http addresses? Pitfalls: a public name that shows a home address, renewal without a person, the key stays on the computer.
Tests: a real iPhone and a real Android phone on the home network, network changed while the app is open.
