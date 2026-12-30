---
id: 4e9bcc259caa
kind: bug
title: A test can start or replace the installed bashy's services when its program is not named *.test
seq: 1798146308
status: todo
priority: p1
labels:
    - today
created: 2026-12-30T05:58:13.401214Z
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
---

29 Dec, 21:31: the agentos tests were built with go test -c into a program without the ending .test. During that run a second 'bashy app serve' and a second 'bashy mcp serve' of the installed bashy started from the test's folder and took the ports of the owner's services; until 21:50 the owner's Today was missing on the pages. Known: bashySelfPath (internal/agentos/agentos.go) takes the installed bashy from PATH when its own name is neither bashy nor *.test, so tests start the real program. Not yet found: which of the tests started the two servers. Wanted: a test never reaches the installed bashy or a running service, whatever its program is called: decide by testing.Testing() or set BASHY_SELF in TestMain, and a guard that fails the test. Related: 526e9314fb6d in the host list (Today tests used the real sign-in on Windows). Until fixed: run them only with go test.
