---
id: 568288db1a4d
kind: bug
title: 'Today chat: an agent can tell the owner something without waiting for a new message'
seq: 1798146079
status: done
priority: p1
created: 2026-12-26T08:58:09.917562Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T10:44:04.081138Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T10:43:11.428986Z
---

Owner, 2026-12-26, in the closing test: "not later improvement. fix it now."

Seen: the new supervisor answered the owner once, then had news and its second reply was refused with "choose a current seat". Cause: todayMail (pkg/meet/today.go) takes one answer per owner message, skips messages with Status "answered", and has no way to write without an open owner message.

Rules
1. The session that holds a seat (or is a window the owner has written to) can write to the owner in that Today conversation at any time: progress, done, a question. One command, data output: `bashy meet dm assistant say --json -- 'TEXT'`; `reply ID` stays for a direct answer and may be used more than once on the same message.
2. Same proof of identity as reply: the proven session with its start time and its own seat or window. A stranger, a replaced session, a shell: refused, nothing written.
3. It appears live on the open page under that agent, without a reload, and the agent list shows an unread mark if another agent is open. After a reload it is still there, once, in order.
4. It is the agent's word: never shown as an approval, a receipt or the owner's text. An owner message stays "answered" as before.
5. A bound against flooding: more than 10 unprompted messages in 10 minutes from one session are refused, with a text that says when it can write again. Same length limit as reply.
6. Refusals name the real reason and the command to run next; "choose a current seat" only when the seat is the problem.
7. The brief an agent gets when it is started or handed a seat tells it this command.
Prior art: reply, its lock and event log are reused; no second store, no new channel.
Contract first, red first: second reply on one message, say without any owner message, wrong session, replaced session, flood bound, live view in the browser, reload.
