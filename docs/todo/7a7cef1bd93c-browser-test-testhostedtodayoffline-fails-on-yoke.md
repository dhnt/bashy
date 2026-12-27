---
id: 7a7cef1bd93c
kind: test
title: Browser test TestHostedTodayOffline fails on yoke main
seq: 1798146193
status: todo
priority: p2
labels:
    - today
created: 2026-12-27T20:29:33.503267Z
---

Seen 2026-12-27 on yoke a3562da5, three of three runs alone (go test -tags verifydom ./pkg/webconsole -run 'TestHostedTodayOffline$'): hosted_today_test.go:72 waiting for function failed: timeout. Not caused by the phone login fix: same result without it. Root cause open. Accept: cause recorded, test green three times in a row.
