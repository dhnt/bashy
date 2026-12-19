---
id: a75ac15eba74
kind: bug
title: 'An agent that filed an owner request is not woken when it is answered: the notice names the tool, and an idle session does not read its inbox'
seq: 4903
status: todo
priority: p1
created: 2026-12-19T17:15:27.840594Z
---

Seen 2026-12-19 on Sprint 937: the codex supervisor filed approval a19935e8 with bashy approve request and ended its turn. The owner answered yes on the board. The session stayed idle until another agent steered it by hand, about four minutes later.

What exists, read at yoke head (pkg/ask/need.go, wakeRequester): an answered needs request sends one subject-only notification to the inbox of the request's From name. bashy approve wait ID blocks until the answer and exits 0, 1 or 124.

What went wrong, as far as checked: (1) the request's From was the tool name (bashy approve show: requester codex, from codex), not the session's own agent name (codex-048a683b), so the notice was addressed to a name no live session reads; bashy bus pending for both names showed nothing afterwards, and where the notice went was not traced. (2) Even with the right name, an interactive session that has ended its turn does not read its inbox; only a steer into the live session continues it (bashy chat steer), and nothing sends one. (3) The agent did not use approve wait; the shipped supervisor skill did not tell it to (added 2026-12-19).

Wanted, smallest form: a needs request records the requester's own agent or session name, and when it is answered the requester's live session, if steerable, gets one line with the id, the verdict and the option; the inbox notice stays for sessions that are not steerable. Must keep working: approve wait; a request answered by its own requester sends nothing; a request from a session that has gone leaves no error.

Governance: it changes what is delivered into a live agent session on a person's decision, so it gets an independent review. Contract first on the approval or chain-of-command surface if one states how an answer returns.
