---
id: a98c118c88b1
kind: feature
title: The dispatcher gives the supervising agent a manager on request, automatically; the Steward UI shows and offers the same
seq: 4453
status: todo
priority: p1
created: 2026-12-14T23:16:23.178899Z
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, lease a manager, see a stalled session'
---

Order: second; independent of the first. Repos: yoke (pool dispatcher, pkg/weave sprint_pool.go, pkg/meet/web), bashy.
Owner 2026-12-14: he started each Codex session by hand, and the supervisor twice had to guess which session he meant. Owner, same day: this must have automatic support. The supervising agent asks the dispatcher for the resource and then delegates; a person clicking in the window is the second route, not the first.
Check first what exists and reuse it: the agent pool and its dispatcher (bashy fleet pool status|reconcile, settings in the fleet pool settings file; only named bindings are enabled, an empty file leaves the pool idle), leases (Sprint 870), bashy sprint handoff N --to band:LN --reviewer SEAT [--vendor V] which already leases a manager from the local pool, circle leases (Sprint 872), and the steward supervise duty (Sprint 873).
Automatic route (the main part):
- Request, then delegate, in one call the supervising agent makes: sprint handoff --to band:LN asks the dispatcher for a seat that fits (band, and optionally vendor or tool). With a warm free seat it is leased at once. With none free and room under the caps, the dispatcher launches one on demand and the handoff completes when it is ready, with no person starting a session. With no room, the request is refused at once with the cause (which cap, who holds the seats) and the command that shows it; nothing waits in silence.
- The result names the leased session, so the supervisor never guesses which session it is.
- The lease is released when the sprint is handed back or ended, and after a stalled or dead manager the supervisor can ask again; verify, do not rebuild.
- An idle pool (no binding) is reported once to the owner as a decision through the approval chain, with the command that adds a binding; the supervisor does not start sessions another way.
- Skill supervisor says: never ask the owner to start a session; request it from the dispatcher.
Window (same calls, for a person): the Steward window shows the pool: bindings, free and leased seats, caps, and what each leased seat is working on. A Lease control beside a sprint row runs the same handoff the agent would and shows the command. A leased session appears in the sessions list with role manager.
Acceptance: tests with a fake pool: a handoff with no live session leases a warm seat and the card names it; with none warm and room under the caps one is launched and leased; at the cap the refusal names the cap and the holder; release on handback. Sandbox e2e with fake agents and a stand-in person: a chat request to run a backlog sprint ends with a manager leased by the dispatcher and working it, with no session started by hand.
