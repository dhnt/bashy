---
id: dbc933f688d1
kind: bug
title: 'yoke pkg/sdlc PR lane shells out to a host git binary (pr_gates.go checkoutCommit: git clone/fetch/checkout) instead of bashy''s own git, so on a lane host whose PATH holds only bashy (the gate host''s driver dir) every tick fails ''could not check out the PR head: git clone ... exit status 128''. Seen 12-13 on the first real tick (qiangli/bashy PR 25, sdlc ref 20261213T175745Z-pr-25-error); venue workaround: lane runner PATH adds /usr/bin:/bin. Fix: run the clone/checkout through bashy''s own git (the yoke git engine in-process, or $BASHY git), with a test that ticks with no git binary on PATH.'
seq: 4347
status: todo
priority: p1
created: 2026-12-13T20:14:14.526919Z
---
