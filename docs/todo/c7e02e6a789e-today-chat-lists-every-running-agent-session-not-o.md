---
id: c7e02e6a789e
kind: bug
title: Today chat lists every running agent session, not only the ones with a sprint role
seq: 1798146078
status: done
priority: p1
created: 2026-12-26T07:03:39.581384Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T12:02:54.6292Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T08:32:27.625691Z
---

Owner, 2026-12-25: "on today/chat, only showing 2 active sessions. there should be 7".

Cause (meet.TodaySeats): the list is built from the assistant, pool sessions started on Today and the manager and supervisor of open
sprints. A session the owner started in a window of their own is in none of them. Checked on the owner's computer: 8 sessions with a
live process and a steerable terminal card; shown running: 2. The feed on the same page says 8 agents live.

Wanted
1. Every live session of this owner on this computer with a steerable terminal is in the list: seat "session:<id>". One entry per
   session: a session that already has a seat (manager, supervisor, member, assistant) is not listed twice; the two cards of one session
   are joined as in SeatSession (same process and start time). Shell cards and ended processes are not sessions.
2. Telling them apart: name and tool as for members, model and level when known, never guessed. Several of one tool: second line with
   what helps a person: the sprint it runs or last wrote on if known, else the folder, and "started 18:12". No bare id as the name.
3. State in words: working, ready, "stopped: plan limit until TIME", "stopped". A stopped session is listed after the running ones,
   readable, with the box closed and the reason; it does not take mail that nobody will read.
4. Writing to it works as for a manager: same delivery, same "Owner mail" line, its reply comes back into this conversation (todayMail and
   reply must accept the new seat), and each session has its own conversation, kept apart from another session of the same tool.
5. Same list on a paired phone (running ones, as now). A session belonging to another OS user or another computer is never listed.
6. The number of running agents here and in the feed's line agree, or the difference is explained in words.
Contract first, red first, with a fixture of 8 sessions like the owner's (two cards each, two on a limit, one stopped, three Claudes).
Check on the real machine read only. Do not send test messages to the owner's real sessions.
