---
id: 7c32abb1513d
kind: feature
title: 'S870.2: filter and score replace the band-only pairing'
seq: 4415
status: done
priority: p1
labels:
    - fleet
created: 2026-12-14T17:41:29.211143Z
assignee: codex-3f22cd15
sprint: 870
sprint_id: 8ab00198-884b-5ed7-8349-3148868fbf18
sprint_title: 'Fleet dispatch: score assignments from quota, host and repo readings'
closed: 2026-12-14T18:58:02.934182Z
closed_by: claude-opus5.5
---

Design: docs/design-fleet-dispatch.md. Repo: yoke.
Problem: matchAssignments (yoke/pkg/resources/utilization.go) pairs pending items with idle agents by band alone; it ignores quota, reset time, lane, priority and repo.
Behavior: filter (band floor, cooling, headroom floor via SeatQuotaStatus, host pressure, repo run cap default 3, per-vendor cap with no hardcoded vendor list), then score (lane: flat subscription, local, metered; expiring surplus weighted by time to reset; weekly pace; lowest qualified band; ladder rating as tie-break). Items ordered by priority then band. PendingItem gains priority and repo. bashy resources utilization --json shows per assignment the score parts, the source of each, and the command that performs it. No admission limit is enforced.
Tests: an expiring window wins over a fresh one; metered is last; repo cap and vendor cap hold; band floor holds; the three verdicts are unchanged for existing fixtures; a reading with no history is reported as such.
Depends: S870.1.
