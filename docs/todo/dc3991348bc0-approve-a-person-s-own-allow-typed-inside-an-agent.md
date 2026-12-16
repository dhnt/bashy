---
id: dc3991348bc0
kind: bug
title: 'approve: a person''s own allow typed inside an agent session is refused, and the error names a fix that is also refused'
seq: 4604
status: todo
priority: p1
labels:
    - approval
reporter: claude-fable5.2
created: 2026-12-16T03:14:38.937127Z
---

Seen 2026-12-16 on a deploy-risk needs request (Sprint 899 hub deploy).

1. The owner typed 'bashy approve allow ID --token T --option O' themself, through the agent tool's run-this-in-my-shell prefix. The command runs under the agent session's process tree, so the caller resolves to the agent session, and it is refused: 'only the human this request is for, or their delegate ... may answer it'.
2. The error's fix says: rerun with --on-instruction. For a request that carries deploy risk that is refused too ('which only the person can allow, even on instruction'). So the error names a fix that cannot work. Rule broken: every error says how to fix it.
3. Net effect: the person said yes in words twice and typed the command once, and the request is still pending. The only routes left are a terminal outside any agent session, or the tray or board, and nothing told them so.

Wanted: for a person-only request the refusal names the routes that work (the Needs-you entry on the board or tray; a terminal that is not under an agent session; the owner token route if configured), and never suggests --on-instruction when the request's risk excludes it. Consider a confirmation route the person can complete from where they are (the tray prompt raised by the refused attempt) so one yes is enough. The guard itself stays: an agent must not be able to allow a deploy.
