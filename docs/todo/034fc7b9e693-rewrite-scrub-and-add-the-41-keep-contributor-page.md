---
id: 034fc7b9e693
kind: doc
title: Rewrite, scrub and add the 41 keep-contributor pages saved from the first dev box to the umbrella kb, in batches; fold the 15 duplicates' marked evidence into their existing pages
seq: 4965
status: todo
priority: p2
labels:
    - kb
reporter: claude-opus5.5
created: 2026-12-21T11:36:12.894149Z
---

Follow-up of c1ec622e (closed on its list). The triage list is PRIVATE: dhnt/docs main, kb-2026-12-20/TRIAGE.md (sections keep-contributor, 41 pages, and duplicate-of, 15 pages; 7 duplicates are marked +evidence). Per page: rewrite and compact it for docs/kb/pages, check every command and gap against current behaviour (several rows say 'needs rewrite: ...'), scrub it (no hosts, logins, addresses, home paths, private names; the pages already use role words), and add it in batches of about ten through a review branch. For a +evidence duplicate, copy only the new fact into the existing page named in the list, then mark it done in the list. The 29 private pages already moved to the private repo's docs/kb; the 73 drop-stale stay dropped; the 11 keep-product pages went to Sprint 946 story cae63c9b.
