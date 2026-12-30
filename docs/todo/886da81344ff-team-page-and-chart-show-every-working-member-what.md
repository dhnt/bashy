---
id: 886da81344ff
kind: task
title: Team page and chart show every working member, what it waits for, and let the owner step in
seq: 1798146355
status: todo
priority: p1
created: 2026-12-30T19:19:26.409952Z
sprint: 1006
sprint_id: 73990730-1310-5fd6-940e-73cb6b149ed5
sprint_title: Install the pages as an app from the browser (iPhone and Android)
---

Owner, 2026-12-30: the Team page did not show the agents that were working; there is a visibility gap. Working agents belong on the team chart and in the chain of command, so that a person can step in when an agent waits for instructions or has stalled. Cause found: the page counts only a leased member as working; a member started for one task is 'live' with no sprint and no task. Wanted: every live member with sprint, task in plain words, manager above it, since when, last sign of life, and one state: working, waits for you, waits for another member, quiet too long, stopped. 'Waits for you' and 'quiet too long' come first and open the member's chat, where the owner can answer. Same record in 'bashy team show --json' and on dhnt.io. Goes with 122ee10ea16a.
