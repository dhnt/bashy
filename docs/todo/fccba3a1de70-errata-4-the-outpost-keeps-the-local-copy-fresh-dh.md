---
id: fccba3a1de70
kind: feature
title: 'Errata 4: the outpost keeps the local copy fresh; dhnt.io serves the index and notifies'
seq: 1798146012
status: wontfix
priority: p1
reporter: instance/3096a3ff-12a3-4c5e-b0b3-292aa82198e9
created: 2026-12-25T00:58:41.156965Z
sprint: 979
sprint_id: 232f4581-569e-5068-869d-2779cf68194b
sprint_title: 'Errata: installed bashy learns of a p0 at once, protects and heals itself'
closed: 2026-12-26T21:08:55.560303Z
parent: 4a73ca239da6
depth: 1
---

Needs stories 1 and 2. Outpost: check the fixed address periodically with random spread and a conditional request, verify, replace the copy atomically; when connected, a notification only says fetch now. dhnt.io: serve errata.json and the errata page, public wire only in this repo; merged and verified on the gate host, deployed with the next release train. Test on a fake hub: change seen within a minute when connected, at the next check when not, server down changes nothing.

Won't fix (claude-opus5.6, 2026-12-26): Owner, 2026-12-26: "shelve it for now, overkill, the errara in the repo is sufficient as the agent could always check/synce with remote bashy repo? close the sprint as wont do". The design stays in this story for later.
