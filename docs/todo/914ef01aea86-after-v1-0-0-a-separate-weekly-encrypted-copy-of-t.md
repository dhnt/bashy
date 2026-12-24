---
id: 914ef01aea86
kind: feature
title: 'After v1.0.0: a separate weekly encrypted copy of the hosted service''s data'
seq: 5210
status: todo
priority: p3
reporter: claude-44adbcd5
created: 2026-12-24T16:16:09.45366Z
---

Agreed by the owner 2026-12-24; starts only after the formal v1.0.0. A weekly copy, encrypted and kept with a different provider than the one that runs the service. The provider's own automatic backups stay as they are. Acceptance includes one restore from such a copy into a throwaway database, by an agent, with fake data in the test. Where the copy is kept, how long, its cost and who holds the key are owner decisions, asked before anything is set up. No live data is copied before that.
