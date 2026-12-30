---
id: dc923dbd1316
kind: feature
title: 'Challenge tracker: one simple page with each challenge, its stage, days left and next step'
seq: 1798146353
status: todo
priority: p2
labels:
    - examples
created: 2026-12-30T19:02:58.333899Z
sprint: 1009
sprint_id: dee2e364-9ea2-513f-9db7-07b061499c33
sprint_title: 'Coding challenges: find them, and a guided way to enter; first run on the DEV New Year Challenge'
---

Owner, 2026-12-30, verbatim: "yes. ules, idea, plan, build, demo, writing, check, submit, look back === validate before submission - a skill-script for validation/ and reminders for due date etc. and maybe a simple web ui tracker etc." ("maybe": after the guide, validator and reminders; it must not delay our entry.)

One page made with bashy ui from the challenge data files: name and source link, stage (1 to 9), days left, open checks from the validator, who has the next step (person or agent), result date. Read-only in the first version; no new store and no server. Same list in the terminal and with --json.

Prior art: idea 2f09d06a694c (tracker for internships, jobs and grants with deadlines) has the same shape; keep the fields general enough to serve it later, build nothing for it now.

Done: shows our DEV New Year entry and one stand-in challenge; opens on the owner's computer; readable on a phone width; tests with stand-in data.
