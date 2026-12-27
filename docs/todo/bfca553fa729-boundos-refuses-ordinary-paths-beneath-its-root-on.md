---
id: bfca553fa729
kind: bug
title: BoundOS refuses ordinary paths beneath its root on Windows
seq: 1798146121
status: todo
priority: p1
labels:
    - windows
created: 2026-12-27T00:21:23.058564Z
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
---

TestBoundOSConfinesPathEscape is red. In external/go-billy/osfs/boundjoin.go joinStack passes a bare drive prefix to filepath.Join and gets drive-relative C:dir. Both Open(inside.txt) and Chroot(sub) are refused with ErrPathEscape for legitimate in-root entries. Fail-closed, no escape seen. Preserve the confinement assertions, exercise ordinary Windows paths and make the test green.
