---
id: 561e6c2d9224
kind: feature
title: S938.4 a story shows as being worked from the first act that names it (a resource claim with --story), with no extra command
seq: 4911
status: done
priority: p2
created: 2026-12-19T18:41:43.921959Z
assignee: pool-3ca2utjm2x5uijg4
sprint: 938
sprint_id: 6c6beb5f-f5c3-5736-b5d4-9f1fa8af5222
sprint_title: 'Owner answers reach the agent that asked: the request names its session, and the answer continues it'
points: 2
closed: 2026-12-19T22:53:37.693104Z
closed_by: pool-3ca2utjm2x5uijg4
submitted_by: pool-3ca2utjm2x5uijg4
submitted: 2026-12-19T22:29:12.584677Z
---

Owner, 2026-12-19, looking at Sprint 937 on the board: "I do not see agents updating the story status." All three stories showed as todo while the manager had held a gate lane for the first one for fifteen minutes.

What exists, read at yoke `da79a882`:
- A worker dispatched with `bashy sprint assign` is recorded on its story (status assigned) by bashy.
- A manager that does a story itself must run `bashy sprint claim N STORY`; nothing else moves the status. On Sprint 935 the manager's stories went from todo straight to submitted, because `sprint submit` claims as a side effect. On Sprint 937 the story was claimed only after the supervisor asked, 18 minutes after work began.
- The first acts on a story already name it: `bashy claim RESOURCE --story SPRINT/STORY` (a gate lane), and a commit with a `Story-ID:` trailer, checked by the commit-msg hook.
- The shipped manager and supervisor skills say to claim at start (bashy `9bdd416f`). A rule in a skill holds only while each agent follows it.

Wanted: a story in a running sprint shows as being worked from the first act that names it, with no extra command. Smallest form: when a resource claim is taken with `--story` for a story that is still todo or ready, and the caller holds the sprint's lease or is the story's assignee, the story is claimed for that caller (the same effect as `bashy sprint claim`), and the thread says what caused it. The worker decides whether the first commit carrying the story's `Story-ID` should do the same, after reading how the hook resolves the caller; if it is more than a few lines, leave it out and say so.

Must keep working: an explicit `sprint claim`; a story already assigned to another agent is not taken over (the existing refusal stands, and the resource claim itself still succeeds); a caller with no lease and no assignment changes nothing; a story in a sprint that is not running is untouched; `sprint submit` still claims as now.

It changes who a story is recorded as belonging to, so it gets a short review by the supervisor.

Contract first if the chain-of-command contract states how a story is claimed. Tests: unit in yoke `pkg/weave` and the claim package.
