---
id: 4174511f8463
kind: bug
title: 'bashy nft: text-mode list output (nft list ruleset / table / chain without -j) is refused'
seq: 4186
status: done
priority: p1
labels:
    - yoke
    - nft
    - applet
created: 2026-12-12T14:44:52.45407Z
assignee: muse-ember
sprint: 847
sprint_id: 11c7a64d-b824-508e-9e0c-bfde8db7e5e7
sprint_title: 'Inherited test failures: bash Bash# Go-interop suite and bashy pre-existing reds, all green'
closed: 2026-12-12T21:51:19.711995Z
closed_by: claude-opus5.5-s838
---

bashy nft (yoke cmds/nft) serves list only as JSON (-j); 'nft list ruleset' and 'nft -a list ruleset' in nft(8)'s text form are refused. Agents read the text form first. Implement the documented text rendering for the subset bashy already models (tables, chains, rules, sets/maps, # handle N with -a), tests against nft(8)'s documented output. Found while merging run #104 (story 2139df8a0733).
