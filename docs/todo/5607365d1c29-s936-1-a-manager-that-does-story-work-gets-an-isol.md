---
id: 5607365d1c29
kind: feature
title: S936.1 a manager that does story work gets an isolated workspace for the sprint
seq: 4891
status: done
priority: p2
created: 2026-12-19T15:24:29.384465Z
assignee: pool-cpyrvqfmzydyuqnu
sprint: 936
sprint_id: 767f98b7-666e-59a1-823a-761a9e7208e0
sprint_title: 'Concurrent work in the same repositories: a workspace for the manager, an overlap report, claimed pin bumps, one kb page'
points: 3
closed: 2026-12-20T04:29:59.812085Z
closed_by: pool-cpyrvqfmzydyuqnu
submitted_by: pool-cpyrvqfmzydyuqnu
submitted: 2026-12-20T04:28:26.551201Z
---

Seen 2026-12-19: Sprint 934's manager edited yoke `pkg/weave` in the shared checkout for a while with nothing committed, so any other agent running tests there tested half-done work. Sprint 935's manager works in its own clones only because the supervisor wrote that into the handoff brief after noticing 934's files by hand.

What exists, read at yoke `798268aa`: a worker dispatched with `sprint assign` or `weave start` gets its own workspace, a full local clone (`pkg/weave/weave_impl.go`, "a full local clone, NOT a worktree"), and `sprint end` reclaims workspaces the sprint owns. A manager handed a sprint (`sprint handoff --to band:L4`) gets none: it starts wherever the pool seat starts and does story work there.

Wanted: a manager that does story work itself has an isolated workspace for the sprint without the brief having to say so. Smallest form expected: one verb that gives the sprint a clone of each repo its stories touch, reusing the existing clone code, prints the paths, and is reclaimed by `sprint end`; the handoff tells the manager to work there. The pool passes the caller’s working directory. Keep launch unchanged and provide the command on demand.

Must keep working: a manager that only dispatches workers needs no workspace; an interactive session that takes a sprint is not moved; `sprint assign` workspaces are unchanged; the umbrella pin bump still lands in the umbrella.

Not in this story: git worktrees (decided against in the code, because a worktree shares objects and refs), sandboxing the seat, workspaces on another host.

Tests: unit in `pkg/weave` with a temporary repository. Acceptance: on a test sprint with stories in two repos the verb yields two clones at origin head, and `sprint end` removes them when clean and keeps and names them when they hold unpushed commits.

## Provide isolated manager work on demand.

1. Two touched repositories yield two independent full clones at origin tips with paths printed.
2. Handoff names the command. Dispatch alone creates no manager clone.
3. Keep interactive directories and assigned worker workspaces unchanged.
4. End removes only clean, integrated clones owned by this sprint.
5. Keep and identify dirty, untracked, unpushed or uncertain work, including when origin cannot be checked.
6. The umbrella pin can still be integrated.
