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
---

See docs/plan-bashy-fits-a-small-computer.md, story 10. Root cause: outpost cmd/outpost/capability_files.go sets the scope to the home folder and the engine indexes all of it; permission log shows Desktop, Downloads and app data requests by 'outpost start'; the index file is 4.3 GB. Use the engine's Viewable rule (shown, not indexed) for guarded folders; limit the index.

Owner 2026-12-27: moved from the shelved Sprint 992 to Sprint 993, for v1.0.0. It does not wait for the shared list of private folders (6b0bbd7d, still shelved): keep a short list for the File Browser in one place that the shared list can take over later.

2026-12-28: to the backlog when Sprint 993 closed; it does not stop people from using Today.
