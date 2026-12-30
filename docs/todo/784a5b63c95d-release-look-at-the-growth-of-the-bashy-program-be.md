---
id: 784a5b63c95d
kind: task
title: 'release: look at the growth of the bashy program before the next size limit raise'
seq: 1798146334
status: todo
created: 2026-12-30T15:16:06.65871Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

The program grew about 2% from 2026-12-26 to rc.66-dev; the limits are now this build + 1% (bashy 8b576c41). Find the largest growth since rc.63 by package (go tool nm -size on linux/amd64), also embedded files, and take out what is not needed. Also correct the help text in tools/release/main.go line 34, which still says +2%.
