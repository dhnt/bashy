---
id: 3d9b8ab8d1c9
kind: bug
title: 'S856-11 Views fit real data: brief sprint board, open rooms, tolerant shaping status; default pages under the hub cap'
seq: 4349
status: done
priority: p0
created: 2026-12-13T20:55:45.39084Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-14T00:34:24.524019Z
closed_by: claude-fable5.2-s856
---

Found 2026-12-13 when the owner ran sprint board --json from Claude desktop on the dev box: the result was 25 MB. S856-6 and S856-7 were accepted on tiny sample data; on a real board the default pushed views do not work.

Measured on the dev box: sprint board --json is 26 MB for 830 sprints (801 done); thread (each sprint's event log) is 17.9 MB of it; titles and state of all sprints are about 92 KB; doing and backlog sprints with stories and briefs about 70 KB. The sprint page renders to 22 MB and bashy ui push refuses it (cap 256 KiB). meet list --json is about 490 KB for 678 rooms (603 closed, 56 open): over the cap. shape status --all needs --user or BASHY_PRINCIPAL, takes over a minute, and fails entirely when one registered app cannot resolve its source checkout.

Fix: (yoke) sprint board --json --brief with a --column filter: id, title, epic, column, owner, primary_goal and todos (id, seq, title, state, priority, brief), no thread, runs, boxes, continuity, goal or acceptance; meet list --json --status open|closed|all; shape StatusAll records a per-app error and continues, and reads the candidate store before resolving a checkout. (bashy) the default pushed set uses sprint board --brief --column doing,backlog (key sprint), sprint board --brief --column done (key sprint-done, titles only), meet list --status open, and shape status --all with the person resolved as today's scheduled job resolves it; the sprint page links to sprint-done. Proof: the e2e seeds a board of several hundred sprints with long threads and asserts every default page is under the cap; then bashy ui push --default --dry-run on the dev box's real board shows every page under the cap. Root cause class: test defect (no realistic-size fixture) exposing a product gap (no brief projection). Spec: docs/plan-faces-and-promotion-2026-12.md.
