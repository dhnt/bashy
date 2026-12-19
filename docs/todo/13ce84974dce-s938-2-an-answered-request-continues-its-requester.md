---
id: 13ce84974dce
kind: feature
title: S938.2 an answered request continues its requester's live session with one fixed-format line
seq: 4905
status: done
priority: p1
reporter: qiangli
created: 2026-12-19T17:17:57.536213Z
assignee: pool-3ca2utjm2x5uijg4
sprint: 938
sprint_id: 6c6beb5f-f5c3-5736-b5d4-9f1fa8af5222
sprint_title: 'Owner answers reach the agent that asked: the request names its session, and the answer continues it'
points: 2
closed: 2026-12-19T22:53:28.405179Z
closed_by: pool-3ca2utjm2x5uijg4
submitted_by: pool-3ca2utjm2x5uijg4
submitted: 2026-12-19T22:28:18.224584Z
parent: a75ac15eba74
---

An agent that filed a request and ended its turn is not continued by the answer. The inbox notice (story 1 makes it reach the right name) is read only when the agent next looks; an idle interactive session never looks. Today another agent or the owner has to steer it by hand.

What exists inside bashy: `bashy chat steer ID TEXT` puts a line into a live steerable session; `bashy chat sessions` says which sessions are steerable; the browser extension's Shape button already steers the most recent live session; `bashy approve wait ID` continues an agent that chose to block.

Outside: approval systems that resume the waiting job on the decision are the norm (a deployment gate resumes its pipeline; a chat approval posts back to the requesting thread). The known pitfall is the injection path: text typed by a person or carried on a request is delivered into an agent as if it were an instruction.

Taken: resume on decision. Not taken: delivering any free text.

Wanted: when a needs request is answered and its requester has a live steerable session, that session gets one line, built by bashy from fixed words: the request id, the verdict, the chosen option id, and the command that shows the rest (`bashy approve show ID`). No title, no reason, no text from the request or the answerer. Sessions that are not steerable keep the inbox notice. The delivery, or why it was not made, is recorded on the request.

Must keep working: the inbox notice; `approve wait`; no steer when the requester answered its own request; no steer into a session showing a trust, sign-in or approval prompt (the existing guard of `chat steer`); a deny is delivered the same way as an allow.

Contract first on `hitl`, one assertion per case, the no-free-text rule included.

Tests: unit with a stand-in session; one end-to-end check with stand-in agents on the gate host, no person present.

Depends on story 1 for the requester's name.
