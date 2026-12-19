---
id: 21ed96c02bc3
kind: bug
title: S933.1 a sprint thread entry is authored by its caller, and a lease bypass notice names the fix
seq: 4878
status: done
priority: p1
reporter: qiangli
created: 2026-12-19T08:14:17.727608Z
assignee: pool-pxozozfbbr6xghlc
sprint: 933
sprint_id: bd0c2ec8-d93c-525f-b17a-e38709c424ad
sprint_title: 'Supervision from an interactive session: identity, lease, credit and the supervisor''s place in the chain'
points: 2
closed: 2026-12-19T11:41:24.829011Z
closed_by: pool-pxozozfbbr6xghlc
submitted_by: pool-pxozozfbbr6xghlc
submitted: 2026-12-19T11:17:35.444357Z
parent: 98feb7a7a2bb
---

Seen on Sprints 931 and 932 (2026-12-19), supervisor in an interactive session with no agent identity in its environment.

Root cause, read at yoke head on 2026-12-19 (`pkg/weave/weave_story.go`, `sprint_lease_token.go`):
- `weaveStoryConductorName` names the author of a thread entry as the sprint's owner or live lease holder BEFORE the caller's own identity. So `bashy sprint comment 932 TEXT` from the supervisor was recorded under the manager's seat name. Any session can put words in the lease holder's mouth on the thread.
- `authorizeSprintLeaseToken` reads the saved lease token only when the caller's identity equals the holder. A session with no identity never matches, so the holder's own `handoff` and `end` are logged "detected bypass", and the notice names no fix unless enforcement is `must`.

Wanted:
1. A thread entry written by a verb a caller runs (comment, review note) carries the caller's identity when it has one. When it has none, the entry is recorded under a name that cannot be mistaken for a seat, never under the lease holder's. Lifecycle entries the holder itself makes are unchanged.
2. The bypass notice names the cause and the command that fixes it, in every enforcement mode.

Contract first: `bashy/shapeware/chain-of-command/CONTRACT.md`, one assertion per case, and the agent-identity contract's check at close because this is who-said-what. Cases that must keep working: a managed manager session (lease token in its environment) writes as itself; a pool seat writes as its seat; `--as NAME` where a verb has it; the holder's token still authorizes accept and end.

Not in this story: giving an interactive session an identity of its own.

Judge: independent review by the supervisor (identity and authority).
