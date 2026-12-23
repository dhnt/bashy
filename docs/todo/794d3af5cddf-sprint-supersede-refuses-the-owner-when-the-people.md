---
id: 794d3af5cddf
kind: bug
title: sprint supersede refuses the owner when the people catalog is empty, and names no fix
seq: 5115
status: todo
priority: p2
created: 2026-12-23T19:24:03.815466Z
---

Seen 2026-12-23. With no entry in bashy person list, isPersonCaller (yoke/pkg/weave/sprint_supersede.go) resolves the owner's own account name as unknown, so 'the person anything' never holds. The error says to ask the steward, who was vacant. bashy whois does recognise the same account as the person this session runs as. Expected: the owner's account is accepted by default, or the error names bashy person add HANDLE. Also: a session acting on the owner's instruction has no recorded on-behalf-of path; the identity had to be passed by environment. Test: empty catalog, owner account supersedes; an unknown name is still refused with a fix that works.
