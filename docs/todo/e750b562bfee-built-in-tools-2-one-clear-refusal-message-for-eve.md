---
id: e750b562bfee
kind: enhancement
title: 'Built-in tools 2: one clear refusal message for every tool'
seq: 1798146023
status: todo
priority: p1
labels:
    - coreutils
created: 2026-12-25T01:38:06.714352Z
sprint: 981
sprint_id: 7dd9d066-2a87-5844-80db-5ad7880a9708
sprint_title: 'Built-in tools: one rule, nothing ignored, nothing half right'
---

In the shared option parser: non-zero exit, nothing changed, names the option and the supported bashy form where there is one, never the system's tool. One test over all tools that a refusal changes no file. Plan: docs/plan-one-rule-for-built-in-tools.md

Also: `bashy git` still hands some forms to a system git, and its refusal tells the caller to retry with `--external=true`. Both go against the rule. List every such place first; removing one that is in use needs our own git to serve the form.
