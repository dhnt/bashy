---
id: 5b5ea98dbb9e
kind: bug
title: S938.1 a needs request records a requester the answer can reach, and an undeliverable answer notice is recorded, not dropped
seq: 4904
status: done
priority: p1
reporter: qiangli
created: 2026-12-19T17:17:56.512695Z
assignee: pool-3ca2utjm2x5uijg4
sprint: 938
sprint_id: 6c6beb5f-f5c3-5736-b5d4-9f1fa8af5222
sprint_title: 'Owner answers reach the agent that asked: the request names its session, and the answer continues it'
points: 2
closed: 2026-12-19T23:06:30.926295Z
closed_by: pool-3ca2utjm2x5uijg4
submitted_by: pool-3ca2utjm2x5uijg4
submitted: 2026-12-19T22:27:27.815875Z
parent: a75ac15eba74
---

Seen 2026-12-19 on Sprint 937: a codex session filed approval a19935e8 and ended its turn; the owner answered on the board; the session stayed idle about four minutes until another agent steered it by hand. Parent todo a75ac15e has the whole account.

Read at yoke `04f623a1` (`pkg/ask/need.go`):
- The request's requester is `callerAgent()`: the caller's agent name, else its instance. For the interactive codex session it recorded "codex", the tool's name; the session's own name in `bashy chat sessions` was `codex-048a683b`.
- `wakeRequester` sends one notice to that name with `bus.NotifyEvent` and discards the error (`_ = notifyFn(...)`). A name that resolves to no reader fails there with nothing recorded. Whether that is what happened to a19935e8 was not traced; neither inbox showed the notice afterwards.

Root cause, two parts, both product defects: the requester recorded for an unstamped interactive session is not a name the notice can reach; and a notice that cannot be delivered is dropped in silence.

Wanted:
1. A needs request records a requester the answer can reach: the session's own registered name when the caller has one, as other verbs already resolve it for that session.
2. When the answer's notice cannot be delivered, that is written on the request (shown by `bashy approve show ID`) with the cause and the command that reaches the requester; the answer itself still succeeds.

Must keep working: a request from a stamped agent or pool seat records the same name as today; a request answered by its own requester sends nothing; `bashy approve wait ID` is unchanged; a requester that has gone produces the record in 2, not an error to the owner.

Contract first: the `hitl` surface (`bashy/shapeware/hitl/CONTRACT.md`), one assertion per case above. `pkg/bus` or `pkg/principal` may be touched, so the agent-identity contract check runs at close.

Tests: unit in `pkg/ask`, reproducing the interactive-session case first as a failing test.
