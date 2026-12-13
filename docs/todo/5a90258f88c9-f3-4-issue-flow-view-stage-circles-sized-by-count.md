---
id: 5a90258f88c9
kind: task
title: 'F3.4 issue-flow view: stage circles sized by count, coloured by age, click for items and trace; card + page via _meta.ui, embeddable in vendor assistants'
seq: 4232
status: todo
priority: p2
labels:
    - fabric
created: 2026-12-13T08:28:39.248955Z
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: bashy fixes itself from runtime evidence (L9 + L6)'
---

Built like examples/today (card.html, page.html), data only from issue flow/trace --json; each action button runs and shows its CLI command; --html static copy.
Acceptance: sandbox render test with fake data; parity test (every UI action has a command). Live checks in Duet/dots/minis are release-train items after go-live.
Design: docs/design-bashy-fabric.md

Addendum (owner, 2026-12-13): shapeware is for all users, not only software engineers (D13). Stage names and every label in the view use everyday words: reported, we're looking at it, waiting for your OK, being fixed, checking, live, done. Refs, gates and classes appear only in a details panel opened on request. Acceptance adds a plain-words check: no sprint numbers, refs or internal terms in the default card text.
