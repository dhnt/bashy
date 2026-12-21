---
id: c1ec622ee29f
kind: task
title: Go over the 169 pages saved from the first dev box's machine kb store and distil what holds
seq: 4936
status: done
priority: p2
created: 2026-12-20T13:23:24.01888Z
assignee: claude-opus5.5
sprint: 947
sprint_id: e6a39621-5526-532e-9003-7bb2092f9921
sprint_title: 'First work on the new dev machine: secrets, four open defects and decisions, and the saved kb'
closed: 2026-12-21T11:36:13.353097Z
closed_by: claude-opus5.5
---

The pages are in the private docs repository under kb-2026-12-20/ (scrubbed, not reviewed). For each: drop what is stale or duplicated; put product knowledge with the 19 pages of the kb verification story (cae63c9b), contributor knowledge in the umbrella kb (docs/kb), private matters in the hosted plane repository's docs. Check a page against current behaviour before keeping a command or a gap.

## Page list, 2026-12-21

The private repository was cloned (with `bashy git --external=true clone`; native clone of a private HTTPS repo ignores the credential helper, todo e4425d5f). All 169 pages were reviewed, each exactly once: keep-product 11 (to the cae63c9b product set), keep-contributor 41 (to docs/kb, after review and scrub), duplicate-of 15 (close into the existing page; evidence copied first where marked), private 29 (to the hosted-plane repository docs), drop-stale 73 (mostly one-off approval-store records). The list with one line per page is PRIVATE and lives in that repository: branch `review/c1ec622e`, file `kb-2026-12-20/TRIAGE.md`. Nothing has moved; the supervisor reviews the list first.

## Closed, 2026-12-21

The supervisor accepted the list (dhnt/docs review/c1ec622e 324431b9) and closed the story on it. Done here: the list merged to the private repo's main; the 29 private pages moved into that repo's own kb store, docs/kb/pages, in one commit (3e9f909); the 73 drop-stale pages stay, dropped by the list. Follow-ups, not in this story: the 11 keep-product pages are named as input on Sprint 946 story cae63c9b; the 41 keep-contributor pages and the 15 duplicates' evidence are a new p2 todo.
