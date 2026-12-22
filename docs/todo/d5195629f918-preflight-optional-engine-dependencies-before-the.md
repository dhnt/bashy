---
id: d5195629f918
kind: task
title: Preflight optional engine dependencies before the build tag matrix
seq: 5050
status: todo
priority: p2
created: 2026-12-22T11:16:16.535957Z
sprint: 385
sprint_id: ba7c814a-ff9a-52db-bc79-f24b804f94ff
sprint_title: Official POSIX certification preparation
---

Venue. On bashy 38f0fd4e after selecting the managed Go adapter, dag test passed lean then failed bashy_engines. github.com/proglottis/gpgme could not execute pkg-config on the bare macOS venue. The library itself was not probed. Related release evidence 3f2c16ace696 records the same host dependency on Linux. Check prerequisites before running this matrix outside the build image.
