---
id: 69f50ef82dd7
kind: test
title: Use a portable local repository URL in examples and stack tests
seq: 1798146119
status: done
priority: p1
created: 2026-12-27T00:15:18.929061Z
assignee: pool-kjfsijgwvmotofsu
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-27T02:19:18.871015Z
closed_by: pool-kjfsijgwvmotofsu
---

Native Windows TestFetchBashyFillsTheExamples fails before checkout. Its local seed uses a drive path where the submodule needs a file URL. Share the working fixture URL helper across the examples and stack tests. Keep product logic and assertions unchanged.
