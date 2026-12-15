---
id: a2ed03dd9d9e
kind: bug
title: Steward app start seats the app process, not the chosen agent
seq: 4492
status: todo
priority: p1
labels:
    - steward
reporter: instance/3b837a6d-1c29-43ac-9817-a93c96bc7d0e
created: 2026-12-15T17:20:44.324742Z
parent: 6880b3fdb935
depth: 1
---

Found while fixing S885.1 item (5). stewardAppStart (bashy internal/agentos/steward_window.go) authorizes and claims the seat with Grantee steward.Self(), i.e. the process running the Steward app, then starts the supervisor for the chosen agent. When that process is not the agent, the seat holder is not --agent and the supervisor's director pass is refused ('steward session names X, but epoch N is held by Y'), the same failure as todo 718b23daca4d. S885.1 made the CLI start refuse that mismatch and print BASHY_AGENT=<agent> claim commands; the app path keeps the old reuse rule (acquireAppStewardSeat) because correcting it needs a grantee principal for a named agent rather than steward.Self(). Expected: the app claims or takes over as the chosen agent, or refuses before launching.
