---
id: 03bc97ae3721
kind: task
title: 'today-chat contract: A-190 and A-194 never start their second test'
seq: 1798146333
status: todo
created: 2026-12-30T15:10:02.179332Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

Test defect. Each console block holds two gotest commands without a blank line between them, so the second command is read as expected output (CONTRACT.md lines 1866 and 1900 on bashy dd6b07d9). TestTodayWaitDesktopWidth and TestTodayWaitVisibilityAndRepeat pass when run directly on yoke a08d309b. Fix: separate the commands as the runner needs, or one assertion per command; then run the judge.
