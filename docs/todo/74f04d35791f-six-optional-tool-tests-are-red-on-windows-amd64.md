---
id: 74f04d35791f
kind: task
title: Six optional-tool tests are red on Windows amd64
seq: 1798146107
status: done
created: 2026-12-26T21:36:22.188335Z
assignee: pool-kjfsijgwvmotofsu
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-27T02:19:11.042269Z
closed_by: pool-kjfsijgwvmotofsu
---

All six are test or venue faults, no product fault found. (1) TestOptionalFrontDoorRunsLinkedWithoutGoOrCache, TestOptionalFrontDoorPassesExitAndSignal, TestOptionalExtHostFirstAndExitCodeAndSignal, TestEmbeddedDefaultsFrontDoorOffline built a program without .exe, which Windows does not start; the first three also joined PATH with ':' , sent SIGTERM or used a /bin/sh stub. (2) TestOptionalExtAdaptersRootOverrides, TestOptionalFrontDoorAdaptersRootOverridesLinked: venue, the compiled test program had a name not ending in .test.exe, so bashySelfPath took an older installed bashy from PATH, which does not know --bashy-optional-tool. Under the right name they pass unchanged, but prove nothing on any system: the test program echoes its arguments and exits 0. They now start a real bashy. Fix is in test files only.
