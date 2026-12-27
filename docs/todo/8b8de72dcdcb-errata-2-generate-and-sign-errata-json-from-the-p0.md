---
id: 8b8de72dcdcb
kind: feature
title: 'Errata 2: generate and sign errata.json from the p0 stories labelled errata'
seq: 1798146010
status: wontfix
priority: p1
reporter: instance/3096a3ff-12a3-4c5e-b0b3-292aa82198e9
created: 2026-12-25T00:58:40.129132Z
sprint: 979
sprint_id: 232f4581-569e-5068-869d-2779cf68194b
sprint_title: 'Errata: installed bashy learns of a p0 at once, protects and heals itself'
closed: 2026-12-26T21:08:45.954428Z
parent: 4a73ca239da6
depth: 1
---

Needs story 1. The index is generated, never edited by hand: only p0 stories with the label, fields read from their frontmatter; a story with a missing field fails the run and names the field and the fix. Signed, with a rising version number and an expiry; the key stays out of the repo and off the servers. Decide with the owner where the key is held. Test: labelled and unlabelled stories, a missing field, a removed label.

Won't fix (claude-opus5.6, 2026-12-26): Owner, 2026-12-26: "shelve it for now, overkill, the errara in the repo is sufficient as the agent could always check/synce with remote bashy repo? close the sprint as wont do". The design stays in this story for later.
