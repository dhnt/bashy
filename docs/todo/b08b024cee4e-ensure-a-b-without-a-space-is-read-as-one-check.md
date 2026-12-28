---
id: b08b024cee4e
kind: bug
title: '@ensure("a","b") without a space is read as one check'
seq: 1798146164
status: todo
priority: p2
created: 2026-12-27T15:59:19.748252Z
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
---

In Bash# @ensure("a","b") without a space after the comma is read as one check named a,b and fails with "command not found". Read a comma between two quoted arguments as a separator with or without a space, or say before the run what is wrong. Done when both spellings run the same two checks, for every decorator that takes a list.
