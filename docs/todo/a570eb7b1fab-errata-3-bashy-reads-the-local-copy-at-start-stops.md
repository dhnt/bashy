---
id: a570eb7b1fab
kind: feature
title: 'Errata 3: bashy reads the local copy at start, stops the harmful command and heals'
seq: 1798146011
status: wontfix
priority: p1
reporter: instance/3096a3ff-12a3-4c5e-b0b3-292aa82198e9
created: 2026-12-25T00:58:40.603845Z
sprint: 979
sprint_id: 232f4581-569e-5068-869d-2779cf68194b
sprint_title: 'Errata: installed bashy learns of a p0 at once, protects and heals itself'
closed: 2026-12-26T21:08:50.07111Z
parent: 4a73ca239da6
depth: 1
---

Needs story 1; uses a fixture index, so it does not wait for story 2. Reads BASHY_HOME/errata.json, no network at start. Stop or warn by command and flags, inside scripts too; recorded override; heal through the existing self update apply path; bashy errata [--json] and a row in self heal check. Without a running outpost the existing detached update check fetches a stale copy. Measure start time before and after and record both.

Won't fix (claude-opus5.6, 2026-12-26): Owner, 2026-12-26: "shelve it for now, overkill, the errara in the repo is sufficient as the agent could always check/synce with remote bashy repo? close the sprint as wont do". The design stays in this story for later.
