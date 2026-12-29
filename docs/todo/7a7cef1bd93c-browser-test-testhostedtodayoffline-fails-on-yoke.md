---
id: 7a7cef1bd93c
kind: bug
title: Browser test TestHostedTodayOffline fails on yoke main
seq: 1798146193
status: done
priority: p2
labels:
    - today
created: 2026-12-27T20:29:33.503267Z
assignee: claude-opus5.6
sprint: 999
sprint_id: 511dd2e7-adb5-572a-8fb3-2d5b9600fcf4
sprint_title: Today chat fixes and the Team page
closed: 2026-12-29T16:32:03.721907Z
closed_by: claude-opus5.6
---

Seen 2026-12-27 on yoke a3562da5, three of three runs alone (go test -tags verifydom ./pkg/webconsole -run 'TestHostedTodayOffline$'): hosted_today_test.go:72 waiting for function failed: timeout. Not caused by the phone login fix: same result without it.

Root cause (2026-12-29): product defect since yoke a0ad5c92. Today keeps unsent words per agent. Words typed before an agent was shown were kept under an empty agent name that nothing read or cleared, so they were lost when the page was left, and a copy stayed in the browser tab after the message was sent. The test was right.

Fix: early words move to the agent that opens, below a draft it already has; a pending message moves with the computer's name; a draft that is not the text being sent stays kept during a send. Contract: today-chat A-168. Tests: TestHostedTodayOffline, TestHostedTodayEarlyWords.

Accept: cause recorded, test green three times in a row; today-chat A-46, A-47, A-48, A-53, A-55 and A-168 pass.
