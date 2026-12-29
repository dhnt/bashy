---
id: f65a794730f3
kind: bug
title: 'bashy''s git: grep -h answers with a help text and success'
seq: 1798146165
status: done
priority: p1
created: 2026-12-27T15:59:20.333473Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T13:08:24.359614Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T23:34:47.68697Z
---

git grep -h prints the help of the command and ends with 0; in git it means: no file names. A script that reads its output goes on with wrong data. Take -h as git does in every verb where git gives it a meaning, serve git grep [-h] REV -- PATH, and end with 129 where a usage text is an answer to a wrong call. Done when the forms give the same output and status as git.
