---
id: 62d866266ab7
kind: bug
title: A repository claim that git took by itself ends with the script that caused it
seq: 1798146191
status: submitted
priority: p1
created: 2026-12-27T19:23:15.86159Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T20:34:41.882935Z
---

Inside an agent's session 'git merge' or 'git commit' takes a claim on the repository without being asked, and the claim stays after the script that ran it has ended. A second agent's ordinary script, which merges and tries again while it cannot, is refused until its own time limit, though nobody works in the repository any more; under bash the same two scripts both finish. Wanted: a claim taken by the git gate inside a script ends when the outermost script ends (also when it fails or is stopped). A claim that somebody asked for by name stays as it is, and so does one taken by a command typed on its own. Two scripts at the same time still take turns or are refused as today.
