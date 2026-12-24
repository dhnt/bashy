---
id: 91506432897d
kind: feature
title: 'Plan one small sprint after rc.60: backup and restore, reliable installs, clean uninstall'
seq: 5187
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T08:10:56.784267Z
---

Owner's go 2026-12-24. Starts after Sprint 973 (rc.60) closes; nothing in the release waits on it. First step is the prior-art look (what bashy and outpost already have for each of the three), then the smallest set of stories.

Added by the owner 2026-12-24: the backup part includes a separate weekly copy of the hosted service's data, encrypted and kept with a different provider than the one that runs it. The provider's own automatic backups stay as they are. Acceptance includes one restore from such a copy into a throwaway database, by an agent, with fake data in the test. Where the copy is kept, how long, its cost, and who holds the key are owner decisions, asked before anything is set up. No live data is copied before that.
