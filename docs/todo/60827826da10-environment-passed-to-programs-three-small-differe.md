---
id: 60827826da10
kind: bug
title: 'Environment passed to programs: three small differences from GNU Bash that rc.59 already had'
seq: 5222
status: todo
priority: p2
labels:
    - engine
reporter: claude-44adbcd5
created: 2026-12-24T19:03:12.94952Z
---

Found 2026-12-24 while comparing the environment a program receives, rc.59 against the rc.60 candidate. All three exist in rc.59 too. (1) After an exported FOO becomes an array, FOO=(1 2), a program still gets FOO=1. (2) After unset -f, a function inherited from the parent is still passed on. (3) PS4 has no default when it is exported. Confirm each against GNU Bash 5.3 through the dag before changing it, one test per case.
