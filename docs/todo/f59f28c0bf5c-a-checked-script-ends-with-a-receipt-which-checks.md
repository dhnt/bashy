---
id: f59f28c0bf5c
kind: feature
title: 'A checked script ends with a receipt: which checks passed, and that no limit refused anything'
seq: 1798146159
status: done
priority: p1
created: 2026-12-27T13:17:08.983171Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
closed: 2026-12-28T11:40:28.647342Z
closed_by: pool-ynrqda2p6kzkttx6
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T17:23:03.106222Z
---

A Bash# script whose @ensure checks all pass ends silently. An agent that receives such a script from another one then reads all inputs and outputs by hand to be sure, which is the work the checks were written to save. Wanted: a script FILE with at least one passed @ensure and status 0 ends with one line on the error output that names the checks that passed and says that no limit refused anything. Not at a prompt, not for -c, not when a check failed or a step was refused (those have their own reports); BASHY_RECEIPT=off turns it off. Also: bashy --help tells a reader who only knows bash what the @ lines are (@guard with its effects, @ensure, how to run a file), since agents look there first.
