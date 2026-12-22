---
id: 6c980a6bf74e
kind: bug
title: A steer names its real sender and origin in the session timeline, not the OS account
seq: 5061
status: todo
priority: p1
labels:
    - supervision
    - group-shaping
created: 2026-12-22T18:24:40.46643Z
---

Observed on 2026-12-21 and 22, while a supervising agent on one machine steered live sessions on another and the owner typed instructions in between. In the room timeline 187 steers carry the owner's account name as actor, whether an agent or the person sent them; most of the others, including relayed messages, have no actor at all. The only sign of the real sender is text the agent typed itself ("From the supervisor ..."). The machine a steer came from is not recorded.

Why it matters: in the owner, admin and contractor workflow several people and agents steer the same session, and the record must say who told the agent what.

Wanted: a steer's timeline event and receipt name the sending person or agent and, when it came from elsewhere, the outpost and the channel (terminal, remote shell, assistant). A sender that cannot be established is recorded as unknown, never as the owner. The sender shown is the authenticated one, not a name the caller typed. Public files keep describing hosts by role.

Acceptance: tests for a local person, a local agent session, a remote agent and a relayed message, each with the right actor and origin in `bashy chat timeline`; no event with an empty actor.

Relates, not refiled: 11b466509957 (a steer returns a delivery state, Sprint 956), 840f8f3eab1c (calls through a vendor assistant carry the owner's identity), 3d738b2b31b0 (the remote supervision retrospective).

Cause, read in yoke `pkg/chat/interact.go` (`principalName`): with no sender named, the sender is `BASHY_PRINCIPAL` when set, otherwise the OS account name. A remote shell therefore signs as the account's owner, and the variable is whatever the caller sets. Where the empty actors come from was not traced.

Second example, 2026-12-22, on the message board: one agent session asked another a question by steer; the answer, sent with `bashy mb send`, arrived with the owner's account name as sender. The receiving agent could have taken it for the owner's own word. The fix covers board messages as well as steers.
