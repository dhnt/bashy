---
id: 5ac4dc3b76a9
kind: task
title: 'S938 follow-up: run the chromedp board DOM tests (yoke pkg/webconsole board_needs_dom_test.go) on a gate lane at bashy 05830b47 / yoke 798268aa; rewritten in Sprint 938 to feed the agenda record, never run (browser, gate host only)'
seq: 4919
status: done
created: 2026-12-19T23:10:32.373276Z
assignee: steward
closed: 2026-12-20T02:20:39.356449Z
---

Run 2026-12-19 by claude-fable5.2 on a claimed gate-host lane (Linux, Go 1.27.4, headless Chrome), a fresh clone of yoke at 798268aa: go test -tags verifydom ./pkg/webconsole -run TestDOMSprintNeeds -count=1 -v. Result: 4 of 4 pass (NeedsYouReadOnly, NeedsYouAnswerButtons, NeedsYouPreservesTypingAcrossRefreshes, NeedsBoxTopPositionCountLatestAndLiveUpdates), 3.6s. This also covers the needs box change of todo 8da3b49d. Lane cleaned and released.
