---
id: d5ad96de7d79
kind: bug
title: weave's isolation warning cannot tell another session's edits in the live checkout from a run's escape
seq: 4895
status: todo
priority: p3
created: 2026-12-19T15:24:35.359355Z
---

Seen 2026-12-19 on yoke run 13: the run stayed in its own workspace; the shared checkout changed because another sprint committed there, and weave reported ISOLATION VIOLATED and refuses the pull without --force. By design the detector is coarse (pkg/weave/weave_isolation.go says a false positive costs one --force). Held: one sighting. If it recurs, the warning could name the changed files and whether a live claim of another holder covers them.
