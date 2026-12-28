---
id: 7f3389d292a0
kind: enhancement
title: 'awk: a slash inside brackets does not end a regular expression'
seq: 1798146174
status: submitted
priority: p2
labels:
    - dhnt-lang
created: 2026-12-27T18:08:18.567631Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-28T02:01:23.014299Z
---

Agents write awk '/[^\/]+\/' with a plain slash inside the brackets, as gawk, mawk and busybox take it. bashy's awk (and the one of macOS) stops with 'unmatched ['. POSIX leaves it open. Done when bashy's awk reads a slash inside a bracket expression of a regular expression, with a test, and still reports a bracket that is not closed on its line.
