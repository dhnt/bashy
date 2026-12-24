---
id: efa6f8f58e06
kind: bug
title: Remote approval is refused when the account name differs from the machine login
seq: 5214
status: todo
priority: p1
labels:
    - approval
reporter: claude-44adbcd5
created: 2026-12-24T18:15:18.460071Z
---

Found 2026-12-24 in the end-to-end check. A request is stored for the machine login of the owner; an approval from the web arrives as the account email, and only its part before the at sign is compared with the login. Where the two differ, the owner's approval is refused (fails closed). In rc.59 and rc.60. Way around: decide at the machine itself.

Direction: the machine knows which account it is paired with; that account and the machine owner's login are the same person, everyone else is not. Take it from the pairing record, never from a name that looks alike. Contract first (who asks, who approves, another account with the same first part refused, a member refused, an unpaired machine refused), then the code, then the agent-identity judge.
