---
id: 31da2d121df8
kind: feature
title: 'Git conformance 3: one clear refusal for options bashy git does not serve'
seq: 1798146016
status: done
priority: p1
labels:
    - git
reporter: instance/3096a3ff-12a3-4c5e-b0b3-292aa82198e9
created: 2026-12-25T01:16:43.726259Z
assignee: pool-sifdlqtlfejmlwze
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
closed: 2026-12-29T17:23:45.243032Z
closed_by: pool-sifdlqtlfejmlwze
parent: e639a459b729
depth: 1
---

Can start before 1. Every verb: an unknown or unserved option exits non-zero before anything is changed, names the option, and says that nothing was changed. It names another bashy spelling when one does the same, and never points to the system's git (owner rule, 2026-12-24: one behaviour on every machine). Use the shared refusal message of Sprint 981 story 2 (e750b562bfee); do not build a second one. Keep the published list of refusals with reasons, generated from the code, and a test per verb that a refusal changes no file.

## State, 2026-12-28

Partly done. In the first run 1,736 tests of the commands that can delete work, and 4,662 everyday tests, ended with a clear refusal. Open: one shared message, and a test that a refusal changes nothing for every verb.
