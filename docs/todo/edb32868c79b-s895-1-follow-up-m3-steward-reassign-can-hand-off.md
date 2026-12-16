---
id: edb32868c79b
kind: bug
title: 'S895.1 follow-up M3: steward reassign can hand off a sprint whose new conductor is outside the local pool'
seq: 4561
status: todo
priority: p1
created: 2026-12-15T20:22:51.070688Z
sprint: 902
sprint_id: 8586785d-6077-51a8-b301-870fa0ab49c9
sprint_title: 'Work flows at the speed an outpost can verify: flow settings with shipped defaults'
---

Independent re-review (codex gpt-6.2-sol) of bashy run #9 ee4d8395: the pre-reassign card reread recognizes only holders backed by a local pool lease. A reviewer that took the sprint from a regular session can be displaced, and a takeover after the reread races the handoff (supervise_progress.go:345, :429; weave_story.go:1629). Fix: treat any conductor/lease holder other than the stalled seat as ownership and recheck under the card lock inside the handoff. Blocking if it breaks the S895 acceptance.
