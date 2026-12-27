---
id: f350b82e44ab
kind: bug
title: Windows clone and worktree add line endings differ from host Git
seq: 1798146124
status: todo
priority: p2
labels:
    - windows
created: 2026-12-27T00:28:16.933687Z
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
---

TestCheckoutEOLMatchesHostGit fails on both 770a1dc0 and c6d58b5e. With Windows system core.autocrlf=true, text=auto differs on clone, clone with stored CR and worktree add. Compare with host Git and keep the named test intact.
