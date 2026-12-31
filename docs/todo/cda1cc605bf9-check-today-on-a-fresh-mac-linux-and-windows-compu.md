---
id: cda1cc605bf9
kind: test
title: Check Today on a fresh Mac, Linux and Windows computer, over dhnt.io and on a phone
seq: 1798146215
status: done
priority: p0
created: 2026-12-28T12:54:28.073961Z
assignee: agy-gemini4-carbon
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
closed: 2026-12-31T09:07:25.557752Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-31T09:04:41.465565Z
---

The last story of the sprint, after the six others. Needs a test version: building one needs the owner's yes.

On each of the three systems, with a fresh profile: install with the documented line; Today is set up without another command; it opens; one scheduled job runs; two updates in a row keep a changed page. Then open the same Today through dhnt.io from another computer and on a paired phone, answer one request there, and see the result on the computer.

A fault that stops people from using Today becomes a p0 story here. All other faults go to the backlog.

2026-12-29, condition from the review of 0ed768532021: the Linux run uses the documented install line on a fresh computer with 2 processors and 4 GB of memory (or a limit of that size). It must exit 0, and Today opens afterwards. The proof of 29 December covered only the setup step, with a developer build.
