---
id: fccba3a1de70
kind: feature
title: 'Errata 4: the outpost keeps the local copy fresh; dhnt.io serves the index and notifies'
seq: 1798146012
status: todo
priority: p1
reporter: instance/3096a3ff-12a3-4c5e-b0b3-292aa82198e9
created: 2026-12-25T00:58:41.156965Z
sprint: 979
sprint_id: 232f4581-569e-5068-869d-2779cf68194b
sprint_title: 'Errata: installed bashy learns of a p0 at once, protects and heals itself'
parent: 4a73ca239da6
depth: 1
---

Needs stories 1 and 2. Outpost: check the fixed address periodically with random spread and a conditional request, verify, replace the copy atomically; when connected, a notification only says fetch now. dhnt.io: serve errata.json and the errata page, public wire only in this repo; merged and verified on the gate host, deployed with the next release train. Test on a fake hub: change seen within a minute when connected, at the next check when not, server down changes nothing.
