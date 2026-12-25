---
id: 9ef9d04a2551
kind: bug
title: 'Built-in tools 1: refuse every option that is ignored or approximated'
seq: 1798146022
status: todo
priority: p1
labels:
    - coreutils
created: 2026-12-25T01:38:06.373483Z
sprint: 981
sprint_id: 7dd9d066-2a87-5844-80db-5ad7880a9708
sprint_title: 'Built-in tools: one rule, nothing ignored, nothing half right'
---

Known: rm --one-file-system, sort --debug, install --strip-program, cp and mv -Z, cp/mv/ln/install --backup=CONTROL (numbered run twice loses the older copy; an unknown value succeeds), stat -f on macOS. Go through all built-in tools once. Display-only options may stay on a listed exception. No new option. One table test. Plan: docs/plan-one-rule-for-built-in-tools.md
