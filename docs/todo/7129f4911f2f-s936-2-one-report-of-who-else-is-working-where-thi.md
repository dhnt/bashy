---
id: 7129f4911f2f
kind: feature
title: S936.2 one report of who else is working where this sprint will work, shown at handoff
seq: 4892
status: done
priority: p2
created: 2026-12-19T15:24:30.052723Z
assignee: pool-cpyrvqfmzydyuqnu
sprint: 936
sprint_id: 767f98b7-666e-59a1-823a-761a9e7208e0
sprint_title: 'Concurrent work in the same repositories: a workspace for the manager, an overlap report, claimed pin bumps, one kb page'
points: 2
closed: 2026-12-20T04:10:53.535417Z
closed_by: pool-cpyrvqfmzydyuqnu
submitted_by: pool-cpyrvqfmzydyuqnu
submitted: 2026-12-20T04:10:46.77098Z
---

Seen 2026-12-19: before handing off Sprint 935 the supervisor found the overlap with live Sprint 934 by reading `git status`, the claim list and the board by hand.

What exists, read at yoke `798268aa`: `sprint prune N` prints a SHARED line per repo (`pkg/weave/weave_story_hygiene.go`). On Sprint 935 it listed sixteen sprints sharing the umbrella, fifteen of them overdue by days with no live manager, and did not name a file or a run.

Wanted: one read-only report, shown by `sprint prune` and printed at handoff, that answers "who else is working where this sprint will work": sprints with a live lease whose stories touch the same repos, runs in flight in those repos, uncommitted files in the shared checkouts of those repos, and live claims on them. A sprint with no live lease is counted, not listed.

Must keep working: `sprint prune`'s other lines; the JSON form keeps its fields and gains the new ones; the report never blocks a handoff.

Tests: unit in `pkg/weave`. Acceptance: with one live and one stale sprint sharing a repo, the report names the live one, its holder and the dirty files, and counts the stale one.

## Report current overlap without changing state.

1. Name each live peer and holder sharing a repository.
2. Count stale peers without listing their names.
3. Include active runs, dirty paths and live claims.
4. Exclude the current sprint and unrelated repositories from peer results.
5. Show consistent facts at prune and handoff. Preserve other lines and existing JSON fields.
6. Unavailable overlap data never prevents handoff.
