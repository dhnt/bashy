---
id: 5a084343092b
kind: bug
title: 'Git conformance 4: everyday commands classified, common options implemented'
seq: 1798146017
status: done
priority: p2
labels:
    - git
reporter: instance/3096a3ff-12a3-4c5e-b0b3-292aa82198e9
created: 2026-12-25T01:16:44.527724Z
assignee: agy-gemini4-carbon
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
closed: 2026-12-29T17:28:50.609252Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: agy-gemini4-carbon
submitted: 2026-12-29T17:26:05.724355Z
parent: e639a459b729
depth: 1
---

Needs 1. add, commit, status, diff, log, branch, tag, clone, fetch, pull, push. Implement what is in common use (the wish counts in flags.jsonl show what agents ask for, checkout -f among them), refuse the rest, file what is large.

## State, 2026-12-28

Partly done. Everyday forms that agents use were added under fcc436f65cc3 and are in main. The first list counts the refused options by command. Open: repeat the suite, then decide which options come next. What is left stays in Sprint 980 (owner, 2026-12-29).
