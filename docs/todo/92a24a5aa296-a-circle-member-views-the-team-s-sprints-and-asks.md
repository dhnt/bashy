---
id: 92a24a5aa296
kind: story
title: A circle member views the team's sprints and asks for changes from their own assistant
seq: 4668
status: todo
priority: p1
labels:
    - gateway
reporter: claude-fable5.2
created: 2026-12-16T08:41:58.312104Z
---

Owner, 2026-12-16: the minimum remote workflow (view sprints, steer) must be judged 'from the perspective of the CS student and the employee of the startup', not only the owner.

Inventory (inspected 2026-12-16, docs/vendor-chat-gateway-mvp.md and the commands):
- Owner of an outpost (a founder, or a student on their own machine): list_tools and run_tool reach their OWN host; sprint show/status/board and steward status/ping run. Same path for every owner.
- A member on someone else's host: run_tool is refused by contract ('an absent, unreachable or non-owned host is refused'). What a member has: apps the owner shared with a circle (bashy share add HOST/APP --circle C), found with apps_list and opened with app_open as a link through the app proxy; shaping wishes inside their scope; addressed requests to a member's agent are Sprint 887 (parked).
- Not yet inspected: whether the sprint board is available as an app an owner can share ('bashy board' is a separate task board app; 'bashy sprint board' is a terminal view).

What remains, just enough, after that one inspection:
1. View: an owner shares the team's sprint board with a circle as a read view through the existing share list; a member's assistant finds and opens it, and can ask for a sprint's status as data. No host paths or other people's addresses in the member view.
2. Steer: a member does not run verbs on the owner's host. Their ask (reprioritize, a new story, a question to a manager) goes as a request up the owner's chain and is decided there, with the answer returned to the member's assistant. Reuse the approval chain and Sprint 887's addressed request.
3. The same two things from a member who has their own outpost.

Acceptance: sandbox with a stand-in owner, an employee with no outpost and a student with one: each sees the shared board through a stand-in assistant; an outsider does not; a member's request reaches the owner's chain and its decision comes back; a member's attempt to run a verb on the owner's host is refused with the request route named.
