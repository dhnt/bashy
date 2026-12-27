---
id: 5a5ae34af9a0
kind: bug
title: The built-in File Browser scans the whole home folder at each start and causes macOS permission popups
seq: 1798146139
status: todo
priority: p1
labels:
    - macos
created: 2026-12-27T08:46:05.947796Z
sprint: 992
sprint_id: 434b5f0c-3594-53de-8379-e65c207ee861
sprint_title: 'bashy fits a small computer: it watches, cleans up and reminds who caused the growth'
---

See docs/plan-bashy-fits-a-small-computer.md, story 10. Root cause: outpost cmd/outpost/capability_files.go sets the scope to the home folder and the engine indexes all of it; permission log shows Desktop, Downloads and app data requests by 'outpost start'; the index file is 4.3 GB. Use the engine's Viewable rule (shown, not indexed) for guarded folders; limit the index.
