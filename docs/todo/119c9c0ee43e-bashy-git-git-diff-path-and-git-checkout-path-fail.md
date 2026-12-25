---
id: 119c9c0ee43e
kind: bug
title: 'bashy git: ''git diff <path>'' and ''git checkout <path>'' fail with ''reference not found''; real git accepts a bare pathspec'
seq: 4472
status: todo
priority: p2
labels:
    - git
reporter: claude-fable5.2
created: 2026-12-15T13:44:10.591545Z
---

Reported 2026-12-15 by the pool-leased claude:opus5.5 manager on Sprint 878, working in the yoke checkout with the installed bashy 7b49cf6: the built-in git rejected 'git diff <path>' and 'git checkout <path>' with 'reference not found'. Real git treats a bare argument that is not a revision as a pathspec (documented: git diff [<options>] [--] [<path>...], git checkout [<tree-ish>] [--] <pathspec>...). Not reproduced by the reporter of this todo. Per the owner rule 'agents are the customer' a legitimate documented form refused by a pure-Go applet is p0: fix the applet, one test per form against real git's behaviour.
