---
id: 55f743702852
kind: feature
title: A script that is handed on says whether it was run, and with which checks
seq: 1798146180
status: done
priority: p1
created: 2026-12-27T18:46:36.349124Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T12:30:52.471868Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T20:34:40.651406Z
---

An agent can hand over a checked script that it never ran; then no check in it ever spoke, and the receiver cannot tell. Wanted: a Bash# script file that ends leaves a record on this machine (hash of the text, folder, exit status, checks passed and not made, time, who). 'bashy skill add' and the team tools that pass a script on say in one line whether this exact text ever ran to its end with its checks passed, and the receiver sees the same line; an option refuses a script that did not. The record says what happened, never that the work is right. No content of the script or of files goes into it. Off with BASHY_RECEIPT=off.
