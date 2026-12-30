---
id: 5513fabd9e25
kind: bug
title: 'Git conformance 2: commands that can delete work are green and block a release'
seq: 1798146015
status: done
priority: p1
labels:
    - git
reporter: instance/3096a3ff-12a3-4c5e-b0b3-292aa82198e9
created: 2026-12-25T01:16:42.850539Z
assignee: claude-opus5.6
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
closed: 2026-12-29T23:23:52.701498Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T17:24:34.331879Z
parent: e639a459b729
depth: 1
---

Needs 1. Fix each failure or refuse the option with nothing changed. Silent losses are p0 and go first. Add this set and the 11 cases of yoke addfc0d25f93 to the release gate.

## State, 2026-12-28

Partly done. The first list named silent wrong results; the repairs are in main. Small shell cases repeated with a build of 5d80398ba on a Mac lost no work: each worked or stopped with an error. Open: repeat the suite after the repairs, and make this set block a release. Two repairs are not merged: hooks and link paths.
