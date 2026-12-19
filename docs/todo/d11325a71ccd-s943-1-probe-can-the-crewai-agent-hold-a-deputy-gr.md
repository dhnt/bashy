---
id: d11325a71ccd
kind: story
title: 'S943.1 probe: can the CrewAI agent hold a deputy grant and make one attributed, scoped act'
seq: 4913
status: done
priority: p2
reporter: qiangli
created: 2026-12-19T20:57:26.543311Z
assignee: pool-wziypnaurcychajg
sprint: 943
sprint_id: 5c2258e9-e0cf-5a91-be26-2fd81cffc1f5
sprint_title: 'A framework agent holds a deputy seat, and one kb page gets any framework in: the two stories Sprint 937 returned, re-reviewed'
points: 1
closed: 2026-12-19T21:18:05.82801Z
closed_by: pool-wziypnaurcychajg
submitted_by: pool-wziypnaurcychajg
submitted: 2026-12-19T21:17:55.084558Z
parent: 852d9374d065
---

The one real unknown left by Sprint 937, as its own first story (owner's supervision rule: put an unknown in a story that only answers whether it can work).

Question: can the CrewAI agent registered by `examples/crewai-crew` (bashy `e0c03ac2`) hold a deputy grant for one sprint and make one scoped act that the journal attributes to it?

What is known, read at yoke `92169e05`:
- A deputy grant names an agent or instance and listed sprints (`pkg/steward/cli_deputy.go`); authority depends on the steward epoch, expiry, revocation, holder and target (`deputy.go`).
- The occupant acts as an instance: its identity comes from the launch stamp (`BASHY_PRINCIPAL`, the instance id). A launched agent gets its instance at launch, so a grant made before launch may not name the instance that later acts. Sprint 937's manager left this as the open design point.
- The crew reaches bashy through a restricted MCP tool list; whether a steward act can be one of those tools, and whether the call carries the crew's identity or the launcher's, is not known.

Do, on plain bashy from a clean bashy home on a claimed gate-host lane, with the local fake model and no credential: register the crew as in the example; grant it deputy for one disposable sprint with the existing steward verbs; have it make one in-scope act and one out-of-scope attempt; read the journal.

Deliver one of two things, and nothing else: the exact commands that worked, with the journal lines showing the act attributed to the crew and the refusal; or the exact failing command and message, filed as a todo under requirement 852d9374d065 with what would have to change. No code change to bashy or yoke in this story. No container.

One point. Stop at 30 minutes and report what is known.
