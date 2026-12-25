---
id: cca7a3d58f1d
kind: bug
title: Automatic error reports are sent to the owner with every word blacked out
seq: 1798146035
status: todo
priority: p2
labels:
    - team
reporter: claude-opus5.6
created: 2026-12-25T06:28:53.730834Z
---

Seen 2026-12-24: a report made by an agent's own mistyped command reached the owner for approval as "bashy sprint [redacted] unknown command [redacted]". Nobody can judge it, and it asks a person for a decision that is not theirs.
Done when: a report whose text is only redactions goes to the agent that made it, never to a person; one that does go to a person says in plain words what failed. Related: 8b2f9be8755f (reports stay out of Needs-you).
