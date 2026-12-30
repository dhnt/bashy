---
id: c62e385f3c1a
kind: feature
title: 'Challenge reminders: tell the person about due dates in time, and prove that they arrive'
seq: 1798146352
status: assigned
priority: p1
labels:
    - examples
created: 2026-12-30T19:02:58.003788Z
due: 2027-01-08T00:00:00Z
assignee: muse-wonder-full
sprint: 1009
sprint_id: dee2e364-9ea2-513f-9db7-07b061499c33
sprint_title: 'Coding challenges: find them, and a guided way to enter; first run on the DEV New Year Challenge'
---

Owner, 2026-12-30, verbatim: "yes. ules, idea, plan, build, demo, writing, check, submit, look back === validate before submission - a skill-script for validation/ and reminders for due date etc. and maybe a simple web ui tracker etc."

Dates come from the challenge data file: own ready date, 3 days and 1 day before the deadline, result day. Text in plain words with the time left in the person's own time zone and the one next step. DEV New Year: ready 2027-01-14; closes 2027-01-17 11:59 PM PST; winners 2027-01-28. Reminders stop once the entry is recorded as submitted; the result day stays.

Reuse: bashy schedule and bashy notify; pattern and once-only marker in 302a91ea9f57 (R3); engine state from 80394689a60f (R1).

TRAP, seen 2026-12-30 on the owner's computer: "bashy schedule list" says "engine: not running (overdue 3)", next runs stuck at 2026-12-19. Also "bashy notify routes" shows no route selected. A reminder set today would be stored; nothing on this computer would fire it. So the script checks the engine and the route first, says plainly when a reminder cannot arrive, and offers a calendar file (.ics) as a second way. It does not start a service or change routes without the person's yes.

Done: a test reminder really reached the owner on this computer; a due date gives exactly one message across two ticks; engine off gives a clear warning; tests with a stand-in clock.
